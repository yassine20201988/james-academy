# 🎩 JAMES Academy

App d'apprentissage gamifiée pour maîtriser Claude — 10 niveaux, 118 missions, défis quotidiens, coach personnel (James), et synchronisation multi-appareils.

## Architecture

| Brique | Outil |
|---|---|
| Code | Ce dépôt GitHub |
| Hébergement | GitHub Pages (`index.html`) |
| Comptes + sauvegarde cloud | Supabase (auth email/mot de passe + table `profiles`) |

## Mise en route

1. **Supabase — base de données** : exécuter `supabase/schema.sql` dans le SQL Editor du projet.
2. **Supabase — authentification** : Dashboard → Authentication → Sign In / Up → Email → décocher **"Confirm email"** (sinon chaque ami devra cliquer un lien de confirmation reçu par email avant de pouvoir se connecter).
3. **Clé API** : dans `index.html`, remplacer `COLLER_LA_CLE_ANON_ICI` par la clé **anon public** (Dashboard → Settings → API Keys). Cette clé est publique par conception ; la sécurité est assurée par les politiques RLS du schéma.
4. **GitHub Pages** : Settings du dépôt → Pages → Source : branche `main`, dossier `/ (root)`.

## Fonctionnement des données

- Chaque utilisateur crée un compte (email + mot de passe) ; sa progression est stockée dans `public.profiles` (une ligne par utilisateur, JSON complet).
- Row Level Security : chacun ne peut lire/écrire que sa propre ligne.
- L'app garde aussi une copie locale (localStorage) et fusionne local + cloud à la connexion : rien ne se perd, même après une utilisation hors ligne.
- Mode invité disponible (sans compte, stockage local uniquement).
