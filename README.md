# Sahel VTU iOS (AltStore)

Native iPhone shell, same logo/design: full-screen Sahel VTU
(https://saheldigitalniger.com/marketplace/vtu), bundle ID com.sahelvtu.app,
version 1.1. Affordable data, easy to use — anytime.

## Build free (no payment, no paid Apple account)
Option A — GitHub Actions: standard macOS runners are free/unlimited on
PUBLIC repositories. Luk must approve: (1) GitHub account use,
(2) this iOS source in a public repo (no secrets in it — only the public
website URL and logo), (3) run workflow "Build Sahel VTU IPA".
Output: unsigned SahelVTU.ipa artifact. AltStore Classic signs it with each
user's free Apple ID; refresh every 7 days.
Option B — Codemagic: free individual plan, 500 macOS M2 minutes/month.
Luk must approve Codemagic signup + connecting the repo. Stay inside free
minutes, no card/payment.
Private GitHub repo also has a free monthly allowance (about 193 macOS
minutes on Free plan) — enough for occasional builds, no public source.

## After IPA exists
1. Host SahelVTU.ipa on the website (/downloads/SahelVTU.ipa).
2. Fill altstore source template (size, sha256, date, downloadURL,
   appPermissions matching the IPA) and host at /altstore.json.
3. Users add source URL in AltStore Classic.
