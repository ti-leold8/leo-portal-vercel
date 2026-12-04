-- Motivo do desligamento de associados (exigência do DM: todo desligamento precisa ser justificado).
-- Rodar UMA vez no SQL Editor do Supabase ANTES de publicar a versão do Apps Script que grava este campo.
-- Sem esta coluna, o PATCH de desligamento retorna erro (coluna inexistente).

ALTER TABLE public.pessoas_rtma
  ADD COLUMN IF NOT EXISTS motivo_desligamento text;

COMMENT ON COLUMN public.pessoas_rtma.motivo_desligamento IS
  'Motivo informado pela secretaria/presidência ao desligar o associado (obrigatório no portal).';

-- Conferência: desligados sem motivo (registros anteriores a esta mudança)
-- SELECT clube_nome, nome, data_desligamento
-- FROM public.pessoas_rtma
-- WHERE status = 'Inativo' AND (motivo_desligamento IS NULL OR btrim(motivo_desligamento) = '')
-- ORDER BY clube_nome, data_desligamento;
