#!/usr/bin/env bash
# Genera páginas interiores del IES Duques de Nájera
BASE=/home/jj/Documentos/ies/src/pages

generate() {
  local FILE="$1"
  local TITLE="$2"
  local SUBTITLE="$3"
  local BREADGROUP="$4"
  local BREADLABEL="$5"
  local ICON="$6"
  local BODY="$7"

  mkdir -p "$(dirname "$FILE")"
  cat > "$FILE" << HEREDOC
---
import Layout from '../../layouts/Layout.astro';
import InnerPage from '../../components/InnerPage.astro';
---
<Layout title="${TITLE} – IES Duques de Nájera">
<InnerPage
  title="${TITLE}"
  subtitle="${SUBTITLE}"
  icon="${ICON}"
  breadcrumbs={[{ label: "${BREADGROUP}", href: "/#${BREADGROUP,,}" }, { label: "${BREADLABEL}" }]}
>
${BODY}
</InnerPage>
</Layout>
HEREDOC
}

# ────────── CENTRO ──────────
cat > "$BASE/centro/historia.astro" << 'EOF'
---
import Layout from '../../layouts/Layout.astro';
import InnerPage from '../../components/InnerPage.astro';
---
<Layout title="Historia y misión – IES Duques de Nájera">
<InnerPage title="Historia y misión" subtitle="Más de 50 años formando a jóvenes riojanos" icon="🏛️"
  breadcrumbs={[{ label: "El Centro", href: "/#conocer" }, { label: "Historia" }]}>
  <div class="prose">
    <h2>Nuestros orígenes</h2>
    <p>El IES Duques de Nájera fue fundado en 1973, siendo uno de los institutos de referencia de La Rioja. A lo largo de más de cinco décadas hemos formado a miles de estudiantes que hoy son parte activa de la sociedad riojana.</p>
    <h2>Misión</h2>
    <p>Ofrecer una educación de calidad, inclusiva e innovadora que prepare a nuestros alumnos para afrontar los retos del siglo XXI, fomentando los valores de respeto, esfuerzo y convivencia.</p>
    <h2>Visión</h2>
    <p>Ser un centro educativo de excelencia y referencia en La Rioja, reconocido por su innovación pedagógica, su compromiso con el entorno y la formación integral del alumnado.</p>
    <h2>Valores</h2>
    <ul>
      <li>🤝 Respeto e inclusión</li>
      <li>💡 Innovación y creatividad</li>
      <li>🌿 Sostenibilidad y responsabilidad ambiental</li>
      <li>🏆 Excelencia y esfuerzo</li>
      <li>🌍 Apertura al mundo y perspectiva internacional</li>
    </ul>
  </div>
</InnerPage>
</Layout>

<style>
.prose { font-size:1rem; line-height:1.8; color:var(--text); }
.prose h2 { font-size:1.35rem; font-weight:700; color:var(--navy); margin:2rem 0 .75rem; padding-bottom:.4rem; border-bottom:2px solid var(--border); }
.prose p { margin-bottom:1rem; }
.prose ul { margin:0 0 1rem 1.5rem; }
.prose li { margin-bottom:.4rem; }
</style>
EOF

cat > "$BASE/centro/equipo-directivo.astro" << 'EOF'
---
import Layout from '../../layouts/Layout.astro';
import InnerPage from '../../components/InnerPage.astro';

const equipo = [
  { nombre: "Carmen López Martínez",  cargo: "Directora",                   email: "direccion@ies-dn.larioja.org" },
  { nombre: "Miguel Ángel Ruiz Pérez", cargo: "Jefe de Estudios",           email: "jefatura@ies-dn.larioja.org" },
  { nombre: "Ana Belén Torres García", cargo: "Jefa de Estudios Adjunta",   email: "jefatura2@ies-dn.larioja.org" },
  { nombre: "Roberto Fernández Sáenz", cargo: "Secretario",                 email: "secretaria@ies-dn.larioja.org" },
  { nombre: "Laura Díaz Hernández",   cargo: "Responsable de Orientación",  email: "orientacion@ies-dn.larioja.org" },
];
---
<Layout title="Equipo directivo – IES Duques de Nájera">
<InnerPage title="Equipo directivo" subtitle="Responsables del centro escolar" icon="👤"
  breadcrumbs={[{ label: "El Centro", href: "/#conocer" }, { label: "Equipo directivo" }]}>
  <div class="team-grid">
    {equipo.map(p => (
      <div class="team-card">
        <div class="team-avatar">{p.nombre.split(' ').map(w => w[0]).slice(0,2).join('')}</div>
        <div class="team-name">{p.nombre}</div>
        <div class="team-cargo">{p.cargo}</div>
        <a class="team-email" href={`mailto:${p.email}`}>{p.email}</a>
      </div>
    ))}
  </div>
</InnerPage>
</Layout>

<style>
.team-grid { display:grid; grid-template-columns:repeat(auto-fill,minmax(220px,1fr)); gap:1.25rem; }
.team-card { background:var(--white); border-radius:var(--radius); box-shadow:var(--shadow); padding:1.75rem 1.5rem; text-align:center; transition:transform var(--trans); }
.team-card:hover { transform:translateY(-4px); }
.team-avatar { width:64px; height:64px; background:linear-gradient(135deg,var(--red),var(--gold)); border-radius:50%; display:flex; align-items:center; justify-content:center; font-weight:800; font-size:1.3rem; color:#fff; margin:0 auto 1rem; }
.team-name { font-weight:700; font-size:.95rem; color:var(--navy); margin-bottom:.25rem; }
.team-cargo { font-size:.8rem; color:var(--muted); margin-bottom:.6rem; }
.team-email { font-size:.78rem; color:var(--red); word-break:break-all; }
.team-email:hover { text-decoration:underline; }
</style>
EOF

cat > "$BASE/centro/profesores.astro" << 'EOF'
---
import Layout from '../../layouts/Layout.astro';
import InnerPage from '../../components/InnerPage.astro';

const departamentos = [
  { nombre: "Lengua Castellana y Literatura",  icon: "📝" },
  { nombre: "Matemáticas",                     icon: "📐" },
  { nombre: "Ciencias Naturales y Biología",   icon: "🔬" },
  { nombre: "Física y Química",                icon: "⚗️" },
  { nombre: "Geografía e Historia",            icon: "🌍" },
  { nombre: "Inglés",                          icon: "🇬🇧" },
  { nombre: "Francés",                         icon: "🇫🇷" },
  { nombre: "Educación Física",                icon: "⚽" },
  { nombre: "Música y Artes",                  icon: "🎨" },
  { nombre: "Tecnología e Informática",        icon: "💻" },
  { nombre: "Formación Profesional",           icon: "🔧" },
  { nombre: "Orientación Educativa",           icon: "🧭" },
];
---
<Layout title="Claustro de profesores – IES Duques de Nájera">
<InnerPage title="Claustro de profesores" subtitle="Departamentos didácticos del centro" icon="👩‍🏫"
  breadcrumbs={[{ label: "El Centro", href: "/#conocer" }, { label: "Profesores" }]}>
  <p style="color:var(--muted);margin-bottom:2rem">El centro cuenta con un claustro de más de 80 docentes distribuidos en los siguientes departamentos didácticos.</p>
  <div class="dept-grid">
    {departamentos.map(d => (
      <div class="dept-card">
        <span class="dept-icon">{d.icon}</span>
        <span class="dept-name">{d.nombre}</span>
      </div>
    ))}
  </div>
</InnerPage>
</Layout>

<style>
.dept-grid { display:grid; grid-template-columns:repeat(auto-fill,minmax(220px,1fr)); gap:1rem; }
.dept-card { background:var(--white); border-radius:var(--radius); box-shadow:var(--shadow); padding:1.1rem 1.25rem; display:flex; align-items:center; gap:.9rem; transition:transform var(--trans); }
.dept-card:hover { transform:translateX(4px); }
.dept-icon { font-size:1.6rem; flex-shrink:0; }
.dept-name { font-weight:600; font-size:.9rem; color:var(--navy); }
</style>
EOF

cat > "$BASE/centro/instalaciones.astro" << 'EOF'
---
import Layout from '../../layouts/Layout.astro';
import InnerPage from '../../components/InnerPage.astro';

const instalaciones = [
  { icon:"🏫", title:"Aulas ordinarias",         desc:"35 aulas equipadas con pizarra digital y proyector." },
  { icon:"🔬", title:"Laboratorios",             desc:"3 laboratorios de Ciencias: Física, Química y Biología." },
  { icon:"💻", title:"Aulas de informática",     desc:"4 salas con 30 ordenadores cada una y conexión de alta velocidad." },
  { icon:"⚽", title:"Polideportivo",             desc:"Pabellón cubierto, pista exterior y vestuarios." },
  { icon:"📚", title:"Biblioteca",               desc:"Más de 12.000 volúmenes, zona de estudio y zona digital." },
  { icon:"🎭", title:"Salón de actos",           desc:"Auditorio con capacidad para 350 personas." },
  { icon:"🍽️", title:"Comedor",                  desc:"Servicio de comedor con menú variado y opciones especiales." },
  { icon:"🌿", title:"Zona exterior",            desc:"Patios y jardines para el recreo y actividades al aire libre." },
];
---
<Layout title="Instalaciones – IES Duques de Nájera">
<InnerPage title="Instalaciones" subtitle="Espacios modernos para el aprendizaje" icon="🏗️"
  breadcrumbs={[{ label: "El Centro", href: "/#conocer" }, { label: "Instalaciones" }]}>
  <div class="inst-grid">
    {instalaciones.map(i => (
      <div class="inst-card">
        <div class="inst-icon">{i.icon}</div>
        <div class="inst-title">{i.title}</div>
        <p class="inst-desc">{i.desc}</p>
      </div>
    ))}
  </div>
</InnerPage>
</Layout>

<style>
.inst-grid { display:grid; grid-template-columns:repeat(auto-fill,minmax(230px,1fr)); gap:1.25rem; }
.inst-card { background:var(--white); border-radius:var(--radius); box-shadow:var(--shadow); padding:1.5rem; transition:transform var(--trans); }
.inst-card:hover { transform:translateY(-4px); }
.inst-icon { font-size:2.2rem; margin-bottom:.75rem; }
.inst-title { font-weight:700; font-size:.95rem; color:var(--navy); margin-bottom:.4rem; }
.inst-desc { font-size:.83rem; color:var(--muted); line-height:1.55; }
</style>
EOF

cat > "$BASE/centro/ampa.astro" << 'EOF'
---
import Layout from '../../layouts/Layout.astro';
import InnerPage from '../../components/InnerPage.astro';
---
<Layout title="AMPA – IES Duques de Nájera">
<InnerPage title="AMPA" subtitle="Asociación de Madres y Padres de Alumnos" icon="👨‍👩‍👧"
  breadcrumbs={[{ label: "El Centro", href: "/#conocer" }, { label: "AMPA" }]}>
  <div class="prose">
    <h2>¿Quiénes somos?</h2>
    <p>La AMPA del IES Duques de Nájera es una asociación sin ánimo de lucro formada por madres y padres del alumnado del centro. Nuestra misión es colaborar activamente con el centro educativo para mejorar la calidad de la enseñanza y el bienestar de los estudiantes.</p>
    <h2>Actividades</h2>
    <ul>
      <li>Organización de actividades extraescolares</li>
      <li>Talleres formativos para familias</li>
      <li>Participación en el Consejo Escolar</li>
      <li>Gestión de becas de libros y material</li>
      <li>Mediación entre familias y centro</li>
    </ul>
    <h2>Contacto AMPA</h2>
    <p>📧 <a href="mailto:ampa@ies-dn.larioja.org" style="color:var(--red)">ampa@ies-dn.larioja.org</a></p>
    <p>📞 <a href="tel:+34941234568" style="color:var(--red)">941 234 568</a> (martes y jueves de 17:00 a 19:00 h)</p>
  </div>
</InnerPage>
</Layout>
<style>
.prose { font-size:1rem; line-height:1.8; }
.prose h2 { font-size:1.35rem; font-weight:700; color:var(--navy); margin:2rem 0 .75rem; padding-bottom:.4rem; border-bottom:2px solid var(--border); }
.prose p { margin-bottom:1rem; }
.prose ul { margin:0 0 1rem 1.5rem; }
.prose li { margin-bottom:.4rem; }
</style>
EOF

cat > "$BASE/centro/consejo-escolar.astro" << 'EOF'
---
import Layout from '../../layouts/Layout.astro';
import InnerPage from '../../components/InnerPage.astro';
---
<Layout title="Consejo Escolar – IES Duques de Nájera">
<InnerPage title="Consejo Escolar" subtitle="Órgano colegiado de participación de la comunidad educativa" icon="🗳️"
  breadcrumbs={[{ label: "El Centro", href: "/#conocer" }, { label: "Consejo Escolar" }]}>
  <div class="prose">
    <h2>¿Qué es el Consejo Escolar?</h2>
    <p>El Consejo Escolar es el órgano de participación de la comunidad educativa en el gobierno del centro. Intervienen representantes del profesorado, familias, alumnado, personal no docente y el Ayuntamiento.</p>
    <h2>Composición</h2>
    <ul>
      <li>Director/a del centro (Presidenta)</li>
      <li>Jefe/a de Estudios</li>
      <li>8 representantes del profesorado</li>
      <li>4 representantes del alumnado</li>
      <li>4 representantes de las familias (AMPA)</li>
      <li>1 representante del personal de administración</li>
      <li>1 representante del Ayuntamiento</li>
      <li>Secretario/a (sin voto)</li>
    </ul>
    <h2>Competencias</h2>
    <p>Aprobar el Proyecto Educativo, la Programación General Anual, el presupuesto, las normas de convivencia y los criterios de admisión del alumnado.</p>
  </div>
</InnerPage>
</Layout>
<style>
.prose { font-size:1rem; line-height:1.8; }
.prose h2 { font-size:1.35rem; font-weight:700; color:var(--navy); margin:2rem 0 .75rem; padding-bottom:.4rem; border-bottom:2px solid var(--border); }
.prose p { margin-bottom:1rem; }
.prose ul { margin:0 0 1rem 1.5rem; }
.prose li { margin-bottom:.4rem; }
</style>
EOF

echo "Centro pages done"
