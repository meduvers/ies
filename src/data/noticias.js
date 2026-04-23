export const noticias = [
  {
    id: 1,
    slug: "semana-cultural-del-duques",
    titulo: "Semana Cultural del Duques",
    fecha: "2026-04-20",
    categoria: "Eventos",
    urgente: true,
    resumen: "La próxima semana comienza nuestra semana cultural plagada de actividades, talleres y charlas para el disfrute de todo el alumnado.",
    contenido: `<p>La próxima semana comienza nuestra semana cultural plagada de actividades, talleres y charlas para el disfrute de todo el alumnado. La organización del festival corre a cargo del PIE "Con voz propia".</p><p>El jueves la AMPA ofrecerá además un choripán en el recreo.</p>`,
    imagen: "/DUQUES-DE-NAJERA-Exterior-1024x576.webp"
  },
  {
    id: 2,
    slug: "matriculacion-pau-junio-2026",
    titulo: "Matriculación PAU Junio 2026",
    fecha: "2026-04-18",
    categoria: "Matrícula",
    urgente: true,
    resumen: "Publicado el horario de matriculación y el calendario de exámenes para las PAU de Junio 2026.",
    contenido: `<p>Ya está disponible toda la información sobre las pruebas PAU de Junio de 2026.</p><ul><li>Horario de matriculación</li><li>Calendario de exámenes</li></ul>`,
    imagen: "/DUQUES-DE-NAJERA-Exterior-1024x576.webp"
  },
  {
    id: 3,
    slug: "becas-estudios-post-obligatorios-2026-2027",
    titulo: "Becas estudios post-obligatorios 2026/2027",
    fecha: "2026-04-15",
    categoria: "Académico",
    urgente: false,
    resumen: "Se ha publicado la información relativa para la solicitud de becas para el curso 2026/2027.",
    contenido: `<p>Encontrarás la información relativa para su solicitud en la secretaría virtual.</p>`
  },
  {
    id: 4,
    slug: "visita-empresas-pradejon",
    titulo: "Visita a dos empresas de Pradejón",
    fecha: "2026-02-13",
    categoria: "Eventos",
    urgente: false,
    resumen: "El alumnado de FP visita las empresas Xexprimir y El Porrón en Pradejón en una actividad del Aula de Emprendimiento.",
    contenido: `<p>El pasado día 13 de febrero el alumnado de 2º de Química y Salud Ambiental, 1º y 2º de Peluquería y Cosmética Capilar estuvieron en Pradejón en una actividad del Aula de Emprendimiento.</p><p>Visitaron la empresa Xexprimir, pionera en el sector de alimentación, y la explotación champiñonera "El Porrón".</p>`
  },
  {
    id: 5,
    slug: "becas-erasmus-grado-superior",
    titulo: "Becas Erasmus Grado Superior",
    fecha: "2026-02-10",
    categoria: "Académico",
    urgente: false,
    resumen: "Posibilidad de realizar prácticas formativas en diferentes países europeos para el alumnado de CFGS.",
    contenido: `<p>El IES Duques de Nájera de Logroño oferta para el alumnado de Ciclos Formativos de Grado Superior del centro, la posibilidad de realizar prácticas formativas (Estancias en Empresas del ciclo), el módulo de Formación en Centros de Trabajo (FCT) o prácticas voluntarias en entidades localizadas en diferentes países europeos o asociados al programa Erasmus+.</p>`
  }
];

export const avisos = [
  { id: 1, titulo: "📋 PAU Junio 2026", texto: "Matriculación y calendario de exámenes", tipo: "urgente", href: "/noticias/matriculacion-pau-junio-2026" },
  { id: 2, titulo: "💰 Becas 26/27", texto: "Estudios post-obligatorios", tipo: "info", href: "/noticias/becas-estudios-post-obligatorios-2026-2027" },
  { id: 3, titulo: "🌍 Becas Erasmus", texto: "Para Grado Superior", tipo: "info", href: "/noticias/becas-erasmus-grado-superior" },
  { id: 4, titulo: "🎉 Semana Cultural", texto: "IV DUQUEREQUÉ HUELLAS", tipo: "urgente", href: "/noticias/semana-cultural-del-duques" }
];
