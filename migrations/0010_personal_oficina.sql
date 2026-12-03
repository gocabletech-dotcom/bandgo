-- BandGo v0.9 · personal de oficina (no músicos) y responsables del evento que no tienen usuario
-- musicos.tipo ahora también puede ser 'oficina'; cargo: manager · booking · administracion · contabilidad · asistente · produccion · prensa · otro
ALTER TABLE musicos ADD COLUMN cargo TEXT;
-- booking y manager del evento como persona del equipo (con o sin usuario para entrar)
ALTER TABLE eventos ADD COLUMN booking_persona_id INTEGER REFERENCES musicos(id) ON DELETE SET NULL;
ALTER TABLE eventos ADD COLUMN manager_persona_id INTEGER REFERENCES musicos(id) ON DELETE SET NULL;
UPDATE eventos SET booking_persona_id = (SELECT m.id FROM musicos m WHERE m.usuario_id = eventos.booking_id AND m.empresa_id = eventos.empresa_id LIMIT 1) WHERE booking_id IS NOT NULL;
UPDATE eventos SET manager_persona_id = (SELECT m.id FROM musicos m WHERE m.usuario_id = eventos.manager_id AND m.empresa_id = eventos.empresa_id LIMIT 1) WHERE manager_id IS NOT NULL;
CREATE INDEX ix_eventos_booking_persona ON eventos(booking_persona_id);
