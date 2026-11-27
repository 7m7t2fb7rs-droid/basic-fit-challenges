-- ============================================================
--  Sens du classement des défis en temps
--  À coller dans Supabase > SQL Editor > New query > Run
--
--  Par défaut, le temps le plus long gagne (suspension, gainage).
--  lower_is_better = true : le plus rapide gagne (ex. brûler
--  100 calories en vélo). Réglable par défi dans l'espace équipe.
--  Le script peut être relancé sans risque.
-- ============================================================

alter table public.challenges
  add column if not exists lower_is_better boolean not null default false;

-- Le défi en cours se gagne au plus rapide.
update public.challenges
set lower_is_better = true
where name = 'Cardio vélo' and metric = 'time';
