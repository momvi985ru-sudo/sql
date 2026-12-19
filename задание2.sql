CREATE DATABASE IF NOT EXISTS chocolate_production;
USE chocolate_production;

CREATE TABLE raw_material (
	idraw_material INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    description1 VARCHAR(255) NOT NULL, 
    date_of_admission DATE NOT NULL,
    title VARCHAR(50) NOT NULL
    );
    
CREATE TABLE documentation (
	iddocumentation INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    number1 VARCHAR(45) NOT NULL UNIQUE, 
    title VARCHAR(50) NOT NULL,
    registration_date DATE NOT NULL,
    description1 VARCHAR(255) NOT NULL,
    idraw_material INT NOT NULL REFERENCES raw_material(idraw_material)
    );
    
CREATE TABLE technical_documentation (
	idtechnical_documentation INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    number1 VARCHAR(45) NOT NULL UNIQUE, 
    title VARCHAR(50) NOT NULL,
    registration_date DATE NOT NULL,
    description1 VARCHAR(255) NOT NULL,
    iddocumentation INT NOT NULL REFERENCES documentation(iddocumentation)
    );

CREATE TABLE production_reglament (
	idtechnical_documentation INT PRIMARY KEY NOT NULL REFERENCES technical_documentation(idtechnical_documentation),
    requirements MEDIUMTEXT NOT NULL
    );

CREATE TABLE receipe (
	idtechnical_documentation INT PRIMARY KEY NOT NULL REFERENCES technical_documentation(idtechnical_documentation),
    composition VARCHAR(255) NOT NULL,
    proposition VARCHAR(255) NOT NULL
    );    
    
CREATE TABLE technological_map (
	idtechnical_documentation INT PRIMARY KEY NOT NULL REFERENCES technical_documentation(idtechnical_documentation),
    operation VARCHAR(255) NOT NULL
    );    

CREATE TABLE production_plan (
	idproduction_plan INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    title VARCHAR(50) NOT NULL,
    registration_date DATE NOT NULL,
    description1 VARCHAR(255) NOT NULL,
    quantity INT NOT NULL, 
    production_date DATE NOT NULL
	);

CREATE TABLE technical_documentation_has_production_plan (
    idtechnical_documentation INT NOT NULL
        REFERENCES technical_documentation(idtechnical_documentation),

    idproduction_plan INT NOT NULL
        REFERENCES production_plan(idproduction_plan),

    PRIMARY KEY (
        idtechnical_documentation,
        idproduction_plan
    )
);

CREATE TABLE production_task (
	idproduction_task INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    number1 VARCHAR(45) NOT NULL UNIQUE,
    title VARCHAR(50) NOT NULL,
    status1 VARCHAR(45) NOT NULL,
    description1 VARCHAR(255) NOT NULL,
    idproduction_plan INT NOT NULL REFERENCES production_plan(idproduction_plan)
    );
    
CREATE TABLE technological_operation (
	idtechnological_operation INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    title VARCHAR(50) NOT NULL,
	operation_type VARCHAR(45) NOT NULL,
    duration TIME NOT NULL,
    description1 VARCHAR(255) NOT NULL,
    idproduction_task INT NOT NULL REFERENCES production_task(idproduction_task)
    );
    
CREATE TABLE production_batch (
	idproduction_batch INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    production_date DATETIME NOT NULL,
	batch_number VARCHAR(50) NOT NULL UNIQUE,
    quantity INT NOT NULL,
    description1 VARCHAR(255),
    idproduction_plan INT NOT NULL REFERENCES production_plan(idproduction_plan)
    );
    
CREATE TABLE technological_operation_has_production_batch (
    idtechnological_operation INT NOT NULL
        REFERENCES technological_operation(idtechnological_operation),

    idproduction_batch INT NOT NULL
        REFERENCES production_batch(idproduction_batch),

    PRIMARY KEY (
        idtechnological_operation,
        idproduction_batch
    )
);

CREATE TABLE final_production (
	idfinal_production INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    title VARCHAR(50) NOT NULL,
    quantity INT NOT NULL,
    release_date DATE NOT NULL,
    description1 VARCHAR(255) NOT NULL,
    production_report TEXT NOT NULL,
    idproduction_batch INT NOT NULL REFERENCES production_batch(idproduction_batch)
    );
    
CREATE TABLE packaging (
	idpackaging INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    package_type VARCHAR(50) NOT NULL,
    quantity INT NOT NULL,
    marking VARCHAR(100) NOT NULL,
    packaging_date DATE NOT NULL,
    description1 VARCHAR(255) NOT NULL,
    idfinal_production INT NOT NULL REFERENCES final_production(idfinal_production)
    );

CREATE TABLE getting_raw_material (
	idgetting_raw_material INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    received_weight DECIMAL(10,2) NOT NULL,
    description1 VARCHAR(255) NOT NULL,
    idproduction_plan INT NOT NULL REFERENCES production_plan(idproduction_plan),
    idraw_material INT NOT NULL REFERENCES raw_material(idraw_material)
    );
    
CREATE TABLE quality_control (
	idquality_control INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    quality_control_protocol TEXT NOT NULL,
	raw_material_quality_control_result BOOLEAN NOT NULL,
    deffect_type VARCHAR(50),
    idraw_material INT NOT NULL REFERENCES raw_material(idraw_material)
    );
    
CREATE TABLE raw_material_return (
	idraw_material_return INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    return_date DATE NOT NULL,
    return_protocol TEXT NOT NULL,
    provider VARCHAR(100) NOT NULL,
    idquality_control INT NOT NULL UNIQUE REFERENCES quality_control(idquality_control)
    );