-- Esquema de la base de datos (Supabase / PostgreSQL)
-- Generado a partir de modelo/modeloclase.json

create table public.profesor (
  dni       text primary key,
  nombre    text not null,
  despacho  text
);

-- Relación "Imparte" (1:N): cada asignatura tiene obligatoriamente un profesor
create table public.asignatura (
  codigo        text primary key,
  nombre        text not null,
  creditos      numeric(4,1) check (creditos > 0),
  dni_profesor  text not null references public.profesor(dni) on update cascade on delete restrict
);
create index asignatura_dni_profesor_idx on public.asignatura(dni_profesor);

create table public.alumno (
  dni     text primary key,
  nombre  text not null,
  email   text unique
);

-- Relación "Matrícula" (N:M) con atributos propios: nota y curso
create table public.matricula (
  codigo_asignatura  text not null references public.asignatura(codigo) on update cascade on delete cascade,
  dni_alumno         text not null references public.alumno(dni) on update cascade on delete cascade,
  nota               numeric(4,2) check (nota between 0 and 10),
  curso              text,
  primary key (codigo_asignatura, dni_alumno)
);
create index matricula_dni_alumno_idx on public.matricula(dni_alumno);

-- Seguridad: RLS activado con acceso abierto para la app (uso académico)
alter table public.profesor   enable row level security;
alter table public.asignatura enable row level security;
alter table public.alumno     enable row level security;
alter table public.matricula  enable row level security;

create policy "acceso app profesor"   on public.profesor   for all to anon, authenticated using (true) with check (true);
create policy "acceso app asignatura" on public.asignatura for all to anon, authenticated using (true) with check (true);
create policy "acceso app alumno"     on public.alumno     for all to anon, authenticated using (true) with check (true);
create policy "acceso app matricula"  on public.matricula  for all to anon, authenticated using (true) with check (true);
