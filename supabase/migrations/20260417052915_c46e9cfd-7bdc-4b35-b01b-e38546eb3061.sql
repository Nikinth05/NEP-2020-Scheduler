-- Lock down all RLS policies to authenticated users only (admin app)
-- Drop all "Public" permissive policies and replace with authenticated-only policies

-- ============ COURSES ============
DROP POLICY IF EXISTS "Public read access" ON public.courses;
DROP POLICY IF EXISTS "Public insert access" ON public.courses;
DROP POLICY IF EXISTS "Public update access" ON public.courses;
DROP POLICY IF EXISTS "Public delete access" ON public.courses;

CREATE POLICY "Authenticated users can view courses" ON public.courses FOR SELECT TO authenticated USING (true);
CREATE POLICY "Authenticated users can insert courses" ON public.courses FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "Authenticated users can update courses" ON public.courses FOR UPDATE TO authenticated USING (true) WITH CHECK (true);
CREATE POLICY "Authenticated users can delete courses" ON public.courses FOR DELETE TO authenticated USING (true);

-- ============ DEPARTMENTS ============
DROP POLICY IF EXISTS "Public read access" ON public.departments;
DROP POLICY IF EXISTS "Public insert access" ON public.departments;
DROP POLICY IF EXISTS "Public update access" ON public.departments;
DROP POLICY IF EXISTS "Public delete access" ON public.departments;

CREATE POLICY "Authenticated users can view departments" ON public.departments FOR SELECT TO authenticated USING (true);
CREATE POLICY "Authenticated users can insert departments" ON public.departments FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "Authenticated users can update departments" ON public.departments FOR UPDATE TO authenticated USING (true) WITH CHECK (true);
CREATE POLICY "Authenticated users can delete departments" ON public.departments FOR DELETE TO authenticated USING (true);

-- ============ FACULTY ============
DROP POLICY IF EXISTS "Public read access" ON public.faculty;
DROP POLICY IF EXISTS "Public insert access" ON public.faculty;
DROP POLICY IF EXISTS "Public update access" ON public.faculty;
DROP POLICY IF EXISTS "Public delete access" ON public.faculty;

CREATE POLICY "Authenticated users can view faculty" ON public.faculty FOR SELECT TO authenticated USING (true);
CREATE POLICY "Authenticated users can insert faculty" ON public.faculty FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "Authenticated users can update faculty" ON public.faculty FOR UPDATE TO authenticated USING (true) WITH CHECK (true);
CREATE POLICY "Authenticated users can delete faculty" ON public.faculty FOR DELETE TO authenticated USING (true);

-- ============ FACULTY_AVAILABILITY ============
DROP POLICY IF EXISTS "Public read access" ON public.faculty_availability;
DROP POLICY IF EXISTS "Public insert access" ON public.faculty_availability;
DROP POLICY IF EXISTS "Public update access" ON public.faculty_availability;
DROP POLICY IF EXISTS "Public delete access" ON public.faculty_availability;

CREATE POLICY "Authenticated users can view faculty_availability" ON public.faculty_availability FOR SELECT TO authenticated USING (true);
CREATE POLICY "Authenticated users can insert faculty_availability" ON public.faculty_availability FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "Authenticated users can update faculty_availability" ON public.faculty_availability FOR UPDATE TO authenticated USING (true) WITH CHECK (true);
CREATE POLICY "Authenticated users can delete faculty_availability" ON public.faculty_availability FOR DELETE TO authenticated USING (true);

-- ============ FACULTY_COURSES ============
DROP POLICY IF EXISTS "Public read access" ON public.faculty_courses;
DROP POLICY IF EXISTS "Public insert access" ON public.faculty_courses;
DROP POLICY IF EXISTS "Public update access" ON public.faculty_courses;
DROP POLICY IF EXISTS "Public delete access" ON public.faculty_courses;

CREATE POLICY "Authenticated users can view faculty_courses" ON public.faculty_courses FOR SELECT TO authenticated USING (true);
CREATE POLICY "Authenticated users can insert faculty_courses" ON public.faculty_courses FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "Authenticated users can update faculty_courses" ON public.faculty_courses FOR UPDATE TO authenticated USING (true) WITH CHECK (true);
CREATE POLICY "Authenticated users can delete faculty_courses" ON public.faculty_courses FOR DELETE TO authenticated USING (true);

-- ============ ROOMS ============
DROP POLICY IF EXISTS "Public read access" ON public.rooms;
DROP POLICY IF EXISTS "Public insert access" ON public.rooms;
DROP POLICY IF EXISTS "Public update access" ON public.rooms;
DROP POLICY IF EXISTS "Public delete access" ON public.rooms;

CREATE POLICY "Authenticated users can view rooms" ON public.rooms FOR SELECT TO authenticated USING (true);
CREATE POLICY "Authenticated users can insert rooms" ON public.rooms FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "Authenticated users can update rooms" ON public.rooms FOR UPDATE TO authenticated USING (true) WITH CHECK (true);
CREATE POLICY "Authenticated users can delete rooms" ON public.rooms FOR DELETE TO authenticated USING (true);

-- ============ STUDENTS (sensitive PII) ============
DROP POLICY IF EXISTS "Public read access" ON public.students;
DROP POLICY IF EXISTS "Public insert access" ON public.students;
DROP POLICY IF EXISTS "Public update access" ON public.students;
DROP POLICY IF EXISTS "Public delete access" ON public.students;

CREATE POLICY "Authenticated users can view students" ON public.students FOR SELECT TO authenticated USING (true);
CREATE POLICY "Authenticated users can insert students" ON public.students FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "Authenticated users can update students" ON public.students FOR UPDATE TO authenticated USING (true) WITH CHECK (true);
CREATE POLICY "Authenticated users can delete students" ON public.students FOR DELETE TO authenticated USING (true);

-- ============ STUDENT_ENROLLMENTS ============
DROP POLICY IF EXISTS "Public read access" ON public.student_enrollments;
DROP POLICY IF EXISTS "Public insert access" ON public.student_enrollments;
DROP POLICY IF EXISTS "Public update access" ON public.student_enrollments;
DROP POLICY IF EXISTS "Public delete access" ON public.student_enrollments;

CREATE POLICY "Authenticated users can view student_enrollments" ON public.student_enrollments FOR SELECT TO authenticated USING (true);
CREATE POLICY "Authenticated users can insert student_enrollments" ON public.student_enrollments FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "Authenticated users can update student_enrollments" ON public.student_enrollments FOR UPDATE TO authenticated USING (true) WITH CHECK (true);
CREATE POLICY "Authenticated users can delete student_enrollments" ON public.student_enrollments FOR DELETE TO authenticated USING (true);

-- ============ TIMETABLE_SLOTS ============
DROP POLICY IF EXISTS "Public read access" ON public.timetable_slots;
DROP POLICY IF EXISTS "Public insert access" ON public.timetable_slots;
DROP POLICY IF EXISTS "Public update access" ON public.timetable_slots;
DROP POLICY IF EXISTS "Public delete access" ON public.timetable_slots;

CREATE POLICY "Authenticated users can view timetable_slots" ON public.timetable_slots FOR SELECT TO authenticated USING (true);
CREATE POLICY "Authenticated users can insert timetable_slots" ON public.timetable_slots FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "Authenticated users can update timetable_slots" ON public.timetable_slots FOR UPDATE TO authenticated USING (true) WITH CHECK (true);
CREATE POLICY "Authenticated users can delete timetable_slots" ON public.timetable_slots FOR DELETE TO authenticated USING (true);