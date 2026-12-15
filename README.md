# Defined Chase First-Party Pixel — Web GTM Tag Template

Official Google Tag Manager **Web** tag template for [Defined Chase Attribution](https://app.definedchase.com).

Deploy Defined Chase's consent-aware first-party attribution pixel natively in Google Tag Manager without copy-pasting Custom HTML `<script>` blocks.

## Features

- **Google Consent Mode v2 native gating**: Checks `analytics_storage` and (by default) `ad_storage` via `isConsentGranted` **before** injecting `v1.js` or emitting any event. Unknown or denied consent writes zero cookies and sends zero network requests.
- **First-party Stape / reverse-proxy CNAME support**: Defaults to `https://app.definedchase.com` (`/portal/dc-attribution/v1.js` + `/portal/api/v2/attribution/collect`) and supports any HTTPS custom first-party origin such as `https://t.yourdomain.com` (`/dc-attribution/v1.js` + `/dc-attribution/collect`).
- **Strict allowlist privacy**: Captures only `page_path`, `referrer_origin`, `referrer_path`, standard UTM parameters, approved click IDs (`gclid`, `wbraid`, `gbraid`, `dclid`, `fbclid`, `ttclid`, `li_fat_id`, `msclkid`, `rdt_cid`, `twclid`), and Defined Chase campaign IDs. Never captures form fields, DOM text, or raw PII.
- **Browser + Server deduplication**: Shares deterministic `event_id` (`dc_<event>_<orderId>` or an explicit variable) with the [Defined Chase Server-Side Attribution](https://github.com/definedchase/gtm-sgtm-tag) sGTM template.
- **Opaque cross-domain linking (`_dc_xdom`)**: Optionally links checkout subdomains/domains via short-lived opaque tokens without exposing raw click IDs.

## Installation

### Option A — GTM Community Template Gallery (Recommended)

1. In your Web GTM container, open **Templates → Tag Templates → Search Gallery**.
2. Search for **Defined Chase First-Party Pixel** and click **Add to workspace**.

### Option B — Manual Import (`template.tpl`)

1. Download `template.tpl` from this directory.
2. In your Web GTM container, open **Templates → Tag Templates → New**.
3. Click the three-dot menu (`⋮`) in the top-right corner → **Import** → select `template.tpl`.
4. Click **Save**.

## Configuration

| Field | Required | Default | Description |
| --- | --- | --- | --- |
| **Site / Tenant Key (`site_key`)** | Yes | — | Your `site_key` from Defined Chase Portal → Attribution Setup (e.g. `dcs_test_site`). |
| **Collector Origin (HTTPS)** | Yes | `https://app.definedchase.com` | Leave default for DC-hosted collection, or set to your HTTPS 1P Stape/proxy CNAME (e.g. `https://t.yourdomain.com`). |
| **Event Name** | Yes | `page_view` | `page_view`, `view_item`, `add_to_cart`, `begin_checkout`, `purchase`, `generate_lead`, or `custom`. |
| **Order / Transaction ID** | No | — | Non-PII order/lead identifier mapped to `transaction_id`. |
| **Conversion Value / Currency** | No | — | Optional metadata hints. Financial conversion truth is owned by the signed server-events endpoint. |
| **Deduplication Event ID** | No | Auto (`dc_<event>_<orderId>`) | Explicit `event_id` shared with Server-Side GTM. |
| **Require Marketing Consent (`ad_storage`)** | No | `true` | Blocks marketing payload until both `analytics_storage` and `ad_storage` are granted. |
| **CMP Vendor / Jurisdiction** | No | `gtm_consent_mode` / `EU` | Recorded on the `consent` snapshot sent to `/api/v2/attribution/collect`. |
| **Allowed Cross-Domain Hostnames** | No | — | Comma-separated bare hostnames (e.g. `checkout.example.com`). |

## Permissions (Least Privilege)

- **`inject_script`**: Restricted to `https://app.definedchase.com/portal/dc-attribution/v1.js` and `https://*/dc-attribution/v1.js`.
- **`access_globals`**: Restricted strictly to `window.__dcPixel`, `window.dcTrack`, and `window.dcAttribution.*` methods (`init`, `setConsent`, `track`, `revoke`, `createDedupeEventId`).
- **`access_consent`**: Read-only access to `analytics_storage`, `ad_storage`, `ad_user_data`, and `ad_personalization`.
- **`get_url`**: Specific read access to `protocol`, `host`, and `path` only (`query: false`).

## GTM Community Template Gallery Submission Checklist

Before submitting to [Google Tag Manager Community Template Gallery](https://tagmanager.google.com/gallery/):

- [ ] Copy this folder (`template.tpl`, `metadata.yaml`, `README.md`, `LICENSE`) to the root of a dedicated public GitHub repository (e.g. `definedchase/gtm-web-pixel`).
- [ ] Import `template.tpl` into a clean Web GTM container and run all 5 built-in tests in GTM Template Editor (**Tests → Run Tests**).
- [ ] Commit `template.tpl` on the public repo's `main` branch, copy the 40-character commit SHA, and update `versions[0].sha` in `metadata.yaml`.
- [ ] Commit and push `metadata.yaml`.
- [ ] Submit the repository URL (`https://github.com/definedchase/gtm-web-pixel`) via the GTM Community Template Gallery submission form.

## License

Licensed under the Apache License, Version 2.0. See [LICENSE](./LICENSE).
