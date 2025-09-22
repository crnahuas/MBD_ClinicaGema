CREATE TABLE COMUNA (
    id_comuna        NUMBER(3) NOT NULL,
    nombre_comuna    VARCHAR2(80 CHAR) NOT NULL
);

ALTER TABLE COMUNA
ADD CONSTRAINT PK_COMUNA
PRIMARY KEY (id_comuna);    

ALTER TABLE COMUNA
ADD CONSTRAINT FK_COMUNA_REGION
FOREIGN KEY (region_id_region)
REFERENCES region (id_region);

CREATE TABLE DIAGNOSTICO (
    cod_diagnostico    NUMBER(3) NOT NULL,
    nombre_diagnostico VARCHAR2(40 CHAR) NOT NULL
);

ALTER TABLE DIAGNOSTICO
ADD CONSTRAINT PK_DIAGNOSTICO
PRIMARY KEY (cod_diagnostico);


CREATE TABLE DIGITADOR (
    rut_digitador    NUMBER(11) NOT NULL,
    dv_digitador     CHAR(1 CHAR) NOT NULL,
    primer_nombre    VARCHAR2(25) NOT NULL,
    segundo_nombre   VARCHAR2(25 CHAR),
    primer_apellido  VARCHAR2(25 CHAR) NOT NULL,
    segundo_apellido VARCHAR2(25)
);

ALTER TABLE DIGITADOR 
ADD CONSTRAINT PK_DIGITADOR
PRIMARY KEY ( rut_digitador );


CREATE TABLE ESPECIALIDAD (
    id_especialidad     NUMBER(20) NOT NULL,
    nombre_expecialidad VARCHAR2(60 CHAR) NOT NULL
);

ALTER TABLE ESPECIALIDAD
ADD CONSTRAINT PK_ESPECIALIDAD
PRIMARY KEY (id_especialidad);


CREATE TABLE ITEM_RECETA (
    cod_receta                  NUMBER(15) NOT NULL,
    cod_medicamento             NUMBER(15) NOT NULL,
    unidades_por_paciente       NUMBER(5),
    dosis_texto                 VARCHAR2(60 CHAR) NOT NULL,
    dias_tratamiento            NUMBER(3) NOT NULL,
    medicamento_cod_medicamento NUMBER(10) NOT NULL,
    receta_cod_receta           NUMBER(3) NOT NULL
);

ALTER TABLE ITEM_RECETA
ADD CONSTRAINT PK_ITEM_RECETA
PRIMARY KEY ( cod_receta,cod_medicamento);

ALTER TABLE ITEM_RECETA
ADD CONSTRAINT FK_ITEM_RECETA_MEDICAMENTO
FOREIGN KEY (medicamento_cod_medicamento)
REFERENCES MEDICAMENTO (cod_med);

ALTER TABLE ITEM_RECETA
ADD CONSTRAINT FK_ITEM_RECETA_MEDICAMENTO
FOREIGN KEY (receta_cod_receta)
REFERENCES RECETA (cod_receta);

CREATE TABLE MEDICAMENTO (
    cod_med                      NUMBER(10) NOT NULL,
    nombre_med                   VARCHAR2(60 CHAR) NOT NULL,
    dosis_recomendada            VARCHAR2(120 CHAR) NOT NULL,
    stock_disponible             NUMBER(7) NOT NULL,
    precio_unitario              NUMBER(10, 2) NOT NULL,
    tipo_medicamento_id_tipo_med NUMBER(3) NOT NULL,
    via_administracion_id_via    NUMBER(3) NOT NULL
);

ALTER TABLE MEDICAMENTO
ADD CONSTRAINT PK_MEDICAMENTO
PRIMARY KEY (cod_med);

ALTER TABLE MEDICAMENTO
ADD CONSTRAINT FK_MEDICAMENTO_TIPO_MEDI
FOREIGN KEY (tipo_medicamento_id_tipo_med)
REFERENCES TIPO_MEDICAMENTO ( id_tipo_med );

ALTER TABLE MEDICAMENTO
ADD CONSTRAINT FK_MEDICAMENTO_IA_ADMIN
FOREIGN KEY (via_administracion_id_via)
REFERENCES via_administracion (id_via);


CREATE TABLE MEDICO (
    rut_medico                   NUMBER(11) NOT NULL,
    dv_medico                    CHAR(1 CHAR) NOT NULL,
    primer_nombre                VARCHAR2(25 CHAR) NOT NULL,
    segundo_nombre               VARCHAR2(25 CHAR),
    primer_apellido              VARCHAR2(25 CHAR) NOT NULL,
    segundo_apellido             VARCHAR2(25 CHAR),
    telefono                     VARCHAR2(15 CHAR),
    especialidad_id_especialidad NUMBER(20) NOT NULL
);

ALTER TABLE MEDICO
ADD CONSTRAINT PK_MEDICO
PRIMARY KEY (rut_medico);

ALTER TABLE MEDICO
ADD CONSTRAINT FK_MEDICO_ESPECIALIDAD
FOREIGN KEY (especialidad_id_especialidad)
REFERENCES ESPECIALIDAD (id_especialidad);


CREATE TABLE PACIENTE (
    rut_paciente     VARCHAR2(11 CHAR) NOT NULL,
    dv_paciente      CHAR(1 CHAR) NOT NULL,
    primer_nombre    VARCHAR2(25 CHAR) NOT NULL,
    segundo_nombre   VARCHAR2(25),
    primer_apellido  VARCHAR2(25 CHAR) NOT NULL,
    segundo_apellido VARCHAR2(25 CHAR),
    ciudad           VARCHAR2(60 CHAR) NOT NULL,
    telefono         VARCHAR2(20 CHAR),
    fecha_nacimiento DATE,
    comuna_id_comuna NUMBER(3) NOT NULL
);

ALTER TABLE PACIENTE
ADD CONSTRAINT PK_PACIENTE
PRIMARY KEY (rut_paciente);

ALTER TABLE PACIENTE
ADD CONSTRAINT paciente_comuna_fk
FOREIGN KEY (comuna_id_comuna)
REFERENCES COMUNA (id_comuna);


CREATE TABLE PAGO (
    id_pago           NUMBER(15) NOT NULL,
    fecha_pago        DATE NOT NULL,
    monto_total       NUMBER(10, 2) NOT NULL,
    metodo_pago       VARCHAR2(20 CHAR) NOT NULL,
    nro_boleta        NUMBER(10) NOT NULL,
    receta_cod_receta NUMBER(3) NOT NULL
);

ALTER TABLE PAGO 
ADD CONSTRAINT PK_PAGO
PRIMARY KEY (id_pago);

ALTER TABLE PAGO
ADD CONSTRAINT FK_PAGO_RECETA
FOREIGN KEY (receta_cod_receta)
REFERENCES RECETA (cod_receta);


CREATE TABLE PAGO_EFECTIVO (
    id_pago         NUMBER(15) NOT NULL,
    id_pago2        NUMBER(15) NOT NULL,
    monto_entregado NUMBER(10, 2) NOT NULL,
    vuelto          NUMBER(10, 2) NOT NULL
);

ALTER TABLE PAGO_EFECTIVO
ADD CONSTRAINT PK_PAGO_EFECTIVO
PRIMARY KEY (id_pago);

ALTER TABLE PAGO_EFECTIVO 
ADD CONSTRAINT PK_PAGO_EFECTIVO
UNIQUE (id_pago_efect);


ALTER TABLE PAGO_EFECTIVO
ADD CONSTRAINT FK_PAGO_EFECTIVO_PAGO
FOREIGN KEY (id_pago)
REFERENCES PAGO (id_pago);


CREATE TABLE PAGO_TARJETA (
    id_pago           NUMBER(15) NOT NULL,
    id_pago2          NUMBER(15) NOT NULL,
    tipo_tarjeta      VARCHAR2(20 CHAR) NOT NULL,
    ultimos_4_digitos CHAR(4 CHAR) NOT NULL,
    autorizacion      VARCHAR2(35 CHAR) NOT NULL,
    cuotas            NUMBER(2) NOT NULL
);

ALTER TABLE PAGO_TARJETA
ADD CONSTRAINT PK_PAGO_TARJETA
PRIMARY KEY (id_pago);

ALTER TABLE PAGO_TARJETA 
ADD CONSTRAINT PK_PAGO_TARJETA
UNIQUE (id_pago_tarj);

ALTER TABLE PAGO_TARJETA
ADD CONSTRAINT FK_PAGO_TARJETA_PAGO
FOREIGN KEY (id_pago)
REFERENCES PAGO (id_pago);


CREATE TABLE PAGO_TRANSFERENCIA (
    id_pago          NUMBER(15) NOT NULL,
    id_pago2         NUMBER(15) NOT NULL,
    banco            VARCHAR2(60 CHAR) NOT NULL,
    cod_confirmacion VARCHAR2(40 CHAR) NOT NULL,
    fecha_hora       TIMESTAMP WITH LOCAL TIME ZONE NOT NULL
);

ALTER TABLE PAGO_TRANSFERENCIA
ADD CONSTRAINT PK_PAGO_TRANSFERENCIA
PRIMARY KEY (id_pago);

ALTER TABLE PAGO_TRANSFERENCIA
ADD CONSTRAINT PK_PAGO_TRANSFERENCIA
UNIQUE (id_pago_transf);

ALTER TABLE PAGO_TRANSFERENCIA
ADD CONSTRAINT FK_PAGO_TRANSFERENCIA_PAGO
FOREIGN KEY (id_pago)
REFERENCES PAGO (id_pago);


CREATE TABLE RECETA (
    cod_receta                  NUMBER(3) NOT NULL,
    observaciones               VARCHAR2(250 CHAR),
    fecha_emision               DATE NOT NULL,
    fecha_vencimiento           DATE,
    diagnostico_cod_diagnostico NUMBER(3) NOT NULL,
    tipo_receta_id_tipo_receta  NUMBER(3) NOT NULL,
    digitador_rut_digitador     NUMBER(11) NOT NULL,
    medico_rut_medico           NUMBER(11) NOT NULL,
    paciente_rut_paciente       VARCHAR2(11 CHAR) NOT NULL
);

ALTER TABLE RECETA
ADD CONSTRAINT PK_RECETA
PRIMARY KEY (cod_receta);

ALTER TABLE RECETA
ADD CONSTRAINT FK_RECETA_DIAGNOSTICO
FOREIGN KEY (diagnostico_cod_diagnostico)
REFERENCES DIAGNOSTICO (cod_diagnostico);

ALTER TABLE RECETA
ADD CONSTRAINT FK_RECETA_DIGITADOR
FOREIGN KEY (digitador_rut_digitador)
REFERENCES DIGITADOR (rut_digitador);

ALTER TABLE RECETA
ADD CONSTRAINT FK_RECETA_MEDICO
FOREIGN KEY (medico_rut_medico)
REFERENCES MEDICO (rut_medico);

ALTER TABLE RECETA
ADD CONSTRAINT FK_RECETA_PACIENTE
FOREIGN KEY (paciente_rut_paciente)
REFERENCES PACIENTE (rut_paciente);

ALTER TABLE RECETA
ADD CONSTRAINT FK_RECETA_TIPO_RECETA
FOREIGN KEY (tipo_receta_id_tipo_receta)
REFERENCES TIPO_RECETA (id_tipo_receta);


CREATE TABLE REGION (
    id_region     NUMBER(3) NOT NULL,
    nombre_region VARCHAR2(60 CHAR) NOT NULL
);

ALTER TABLE REGION
ADD CONSTRAINT PK_REGION
PRIMARY KEY (id_region);

CREATE TABLE TIPO_MEDICAMENTO (
    id_tipo_med NUMBER(3) NOT NULL,
    nombre_med  VARCHAR2(40 CHAR) NOT NULL
);

ALTER TABLE TIPO_MEDICAMENTO
ADD CONSTRAINT PK_TIPO_MEDICAMENTO
PRIMARY KEY (id_tipo_med);


CREATE TABLE TIPO_RECETA (
    id_tipo_receta NUMBER(3) NOT NULL,
    nombre_receta  VARCHAR2(40 CHAR) NOT NULL
);

ALTER TABLE TIPO_RECETA
ADD CONSTRAINT PK_TIPO_RECETA
PRIMARY KEY (id_tipo_receta);


CREATE TABLE VIA_ADMINISTRACION (
    id_via     NUMBER(3) NOT NULL,
    nombre_via VARCHAR2(40 CHAR) NOT NULL
);

ALTER TABLE VIA_ADMINISTRACION
ADD CONSTRAINT PK_VIA_ADMINISTRACION
PRIMARY KEY (id_via);
