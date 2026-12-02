
-- ==========================================
-- PORTFOLIO DATABASE SCHEMA
-- ==========================================

-- CREATE SCHEMA
CREATE SCHEMA IF NOT EXISTS portfolio;


-- ==========================================
-- 1. COURSE TABLE
-- ==========================================

CREATE TABLE portfolio.course (
    course_id BIGINT GENERATED ALWAYS AS IDENTITY,
    course_code VARCHAR(20) NOT NULL,
    course_name VARCHAR(150) NOT NULL,

    CONSTRAINT pk_course
        PRIMARY KEY (course_id),

    CONSTRAINT uq_course_code
        UNIQUE (course_code),

    CONSTRAINT chk_course_code
        CHECK (LENGTH(TRIM(course_code)) > 0),

    CONSTRAINT chk_course_name
        CHECK (LENGTH(TRIM(course_name)) > 0)
);


-- ==========================================
-- 2. PROJECT TABLE
-- ==========================================

CREATE TABLE portfolio.project (
    project_id BIGINT GENERATED ALWAYS AS IDENTITY,
    course_id BIGINT NOT NULL,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    video_url TEXT,
    github_url TEXT,
    project_date DATE,

    CONSTRAINT pk_project
        PRIMARY KEY (project_id),

    CONSTRAINT fk_project_course
        FOREIGN KEY (course_id)
        REFERENCES portfolio.course(course_id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_project_title
        CHECK (LENGTH(TRIM(title)) > 0)
);


-- ==========================================
-- 3. PROJECT IMAGE TABLE
-- ==========================================

CREATE TABLE portfolio.project_image (
    image_id BIGINT GENERATED ALWAYS AS IDENTITY,
    project_id BIGINT NOT NULL,
    image_url TEXT NOT NULL,
    caption VARCHAR(200),
    display_order INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT pk_project_image
        PRIMARY KEY (image_id),

    CONSTRAINT fk_project_image_project
        FOREIGN KEY (project_id)
        REFERENCES portfolio.project(project_id)
        ON DELETE CASCADE,

    CONSTRAINT chk_project_image_url
        CHECK (LENGTH(TRIM(image_url)) > 0),

    CONSTRAINT chk_project_image_order
        CHECK (display_order > 0)
);
