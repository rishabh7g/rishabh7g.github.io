# rishabh7g.github.io

Unified web UI monorepo and Home portal hosted on GitHub Pages at [`https://rishabh7g.github.io/`](https://rishabh7g.github.io/).

## Applications

| App | Route | Description |
| :--- | :--- | :--- |
| Home Portal | `/` | Navigation hub with live Raspberry Pi sync status from `/app-data/status/heartbeat.json`. |
| Prediction vs. Reality | `/predictions/` | Kalshi implied predictions vs. actual spot prices (reads from `/app-data/predictions/`). |
| Guided Home Fitness | `/guided-home-fitness/` | External link to the untouched [`guided-home-fitness`](https://github.com/rishabh7g/guided-home-fitness) PWA. |

## Adding a New App

1. Add your app under `apps/<app-name>/` (either static HTML/JS/CSS or a Vite/React app with `package.json`).
2. Add a navigation card in `apps/home/index.html`.
3. Push to `main` — `.github/workflows/deploy.yml` runs `scripts/build.sh` and publishes `./dist` to GitHub Pages.

> Note: `guided-home-fitness` and `app-data` are reserved paths mounted by their own GitHub Pages repositories and cannot be used as app directory names.
