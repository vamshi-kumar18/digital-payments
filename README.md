# Rupee Atlas

Compare payment apps and bank performance across India, then explore PhonePe transactions by state and district.

![Interactive dashboard](preview.png)

## What the results show

The three largest payer apps accounted for 84.91% of November 2026 volume. Bank performance is a separate August 2025 snapshot. Regional data covers PhonePe only.

## Publish on GitHub Pages

Upload the contents of this folder to a dedicated repository. Keep docs/index.html directly under docs. Under Settings → Pages choose Deploy from a branch, main and /docs, then save. Use the URL GitHub provides after deployment.

Preview the site with `python3 -m http.server 8080 --directory docs` and open http://localhost:8080/. The site loads JSON over HTTP.

## Run locally

Start in the repository root. Use Python 3.

```bash
python3 -m http.server 8502 --bind 127.0.0.1 --directory docs
```

Open http://127.0.0.1:8502/. The compiled site works without Node. To change React components, run npm ci and npm run build. Source data for the geographic rebuild is fetched separately as described in the reference.

## Verify and explore

Run `python3 -m unittest discover -s tests` from the repository root. See [technical notes](REFERENCE.md) for the data and approach.

- **docs/** contains the published site. Keep private data, credentials and model files out of this directory.
- **src/** contains the analysis and data preparation code.
- **tests/** contains automated checks.
- **web/** contains the dashboard source.

Review data and third-party licensing before redistribution. Only publish material you are authorized to share.
