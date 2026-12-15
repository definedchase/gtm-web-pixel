___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Defined Chase First-Party Pixel",
  "brand": {
    "id": "github.com_definedchase",
    "displayName": "Defined Chase",
    "thumbnail": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAIAAAAlC+aJAAAAb0lEQVR42u3YsQnAMAwEQK2Qzn2KkP1n8hz2ChFJDMInvrMQXCOwop936QQAAAAAwCvA0a7SAQAAAAAAAAAA2AMwMvXTBAAAgO8AqdfnPeu2EAAAAAAAAID/AAAAgLMKAAAAAAAAAAAAAAAAAEDNTBxFnuNp12qOAAAAAElFTkSuQmCC"
  },
  "description": "Consent-aware first-party attribution pixel for Defined Chase Attribution. Checks Google Consent Mode v2 before loading or firing, captures strictly allowlisted UTMs and ad click IDs, supports custom 1P Stape CNAME collector origins, and never captures raw PII.",
  "containerContexts": [
    "WEB"
  ],
  "categories": [
    "ANALYTICS",
    "CONVERSIONS"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "tenantKey",
    "displayName": "Site / Tenant Key (site_key)",
    "simpleValueType": true,
    "help": "Your Defined Chase Attribution site_key from Portal -> Attribution Setup (for example: dcs_test_site).",
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "collectorOrigin",
    "displayName": "Collector Origin (HTTPS)",
    "simpleValueType": true,
    "defaultValue": "https://app.definedchase.com",
    "help": "Default: https://app.definedchase.com. For first-party Stape or reverse-proxy CNAME hosting, enter your HTTPS origin (for example: https://t.yourdomain.com).",
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      },
      {
        "type": "REGEX",
        "args": [
          "^https://[^\\s/]+$"
        ]
      }
    ]
  },
  {
    "type": "SELECT",
    "name": "eventName",
    "displayName": "Event Name",
    "macrosInSelect": false,
    "selectItems": [
      {
        "value": "page_view",
        "displayValue": "Page View (page_view)"
      },
      {
        "value": "view_item",
        "displayValue": "View Item (view_item)"
      },
      {
        "value": "add_to_cart",
        "displayValue": "Add to Cart (add_to_cart)"
      },
      {
        "value": "begin_checkout",
        "displayValue": "Begin Checkout (begin_checkout)"
      },
      {
        "value": "purchase",
        "displayValue": "Purchase (purchase)"
      },
      {
        "value": "generate_lead",
        "displayValue": "Generate Lead (generate_lead)"
      },
      {
        "value": "custom",
        "displayValue": "Custom Event"
      }
    ],
    "simpleValueType": true,
    "defaultValue": "page_view"
  },
  {
    "type": "TEXT",
    "name": "customEventName",
    "displayName": "Custom Event Name",
    "simpleValueType": true,
    "help": "Lowercase snake_case event name (never include PII or query strings).",
    "enablingConditions": [
      {
        "paramName": "eventName",
        "paramValue": "custom",
        "type": "EQUALS"
      }
    ],
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "ecommerceGroup",
    "displayName": "Order & Deduplication (Optional)",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "orderId",
        "displayName": "Order / Transaction ID (transaction_id)",
        "simpleValueType": true,
        "help": "Non-PII order or lead ID used to correlate browser and server conversion events."
      },
      {
        "type": "TEXT",
        "name": "value",
        "displayName": "Conversion Value (Optional Metadata)",
        "simpleValueType": true,
        "help": "Optional numeric order value hint. Authoritative financial value is owned by Defined Chase Server-Side Attribution."
      },
      {
        "type": "TEXT",
        "name": "currency",
        "displayName": "Currency (ISO-4217, e.g. EUR / USD)",
        "simpleValueType": true,
        "help": "Optional 3-letter ISO-4217 currency code (e.g. EUR, USD)."
      },
      {
        "type": "TEXT",
        "name": "eventId",
        "displayName": "Deduplication Event ID (event_id)",
        "simpleValueType": true,
        "help": "Shared event_id for browser + server deduplication. When blank and Order ID is set, auto-derives dc_<event>_<orderId>."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "consentAndPrivacyGroup",
    "displayName": "Consent & Cross-Domain Settings",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "requireMarketingConsent",
        "checkboxText": "Require Marketing Consent (ad_storage) before firing",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "When enabled (default), both analytics_storage and ad_storage must be granted in Google Consent Mode v2 before loading the pixel or sending events."
      },
      {
        "type": "TEXT",
        "name": "cmpVendor",
        "displayName": "CMP Vendor Label",
        "simpleValueType": true,
        "defaultValue": "gtm_consent_mode",
        "help": "Recorded in consent_receipt metadata (for example: cookiebot, onetrust, cookieyes, gtm_consent_mode)."
      },
      {
        "type": "TEXT",
        "name": "jurisdiction",
        "displayName": "Consent Jurisdiction",
        "simpleValueType": true,
        "defaultValue": "EU",
        "help": "Consent jurisdiction code (EU, EEA, UK, US-CA, US, or GLOBAL)."
      },
      {
        "type": "TEXT",
        "name": "allowedCrossDomains",
        "displayName": "Allowed Cross-Domain Hostnames (Optional)",
        "simpleValueType": true,
        "help": "Comma-separated bare hostnames for opaque _dc_xdom cross-domain linking (for example: checkout.example.com,shop.example.com)."
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const injectScript = require('injectScript');
const callInWindow = require('callInWindow');
const copyFromWindow = require('copyFromWindow');
const setInWindow = require('setInWindow');
const isConsentGranted = require('isConsentGranted');
const getUrl = require('getUrl');
const getTimestampMillis = require('getTimestampMillis');
const makeString = require('makeString');
const makeNumber = require('makeNumber');
const Math = require('Math');

const DEFAULT_ORIGIN = 'https://app.definedchase.com';

function trimString(val) {
  if (val === undefined || val === null) return '';
  return makeString(val).trim();
}

function stripTrailingSlashes(str) {
  let out = str;
  while (out.length > 0 && out.charAt(out.length - 1) === '/') {
    out = out.slice(0, out.length - 1);
  }
  return out;
}

function pad2(num) {
  const s = makeString(num);
  return s.length < 2 ? '0' + s : s;
}

function pad3(num) {
  const s = makeString(num);
  if (s.length === 1) return '00' + s;
  if (s.length === 2) return '0' + s;
  return s;
}

function pad4(num) {
  let s = makeString(num);
  while (s.length < 4) s = '0' + s;
  return s;
}

// Pure integer-math UTC ISO-8601 formatter (GTM Sandboxed JS omits Date)
function epochMillisToIso(ms) {
  const safeMs = ms >= 0 ? Math.floor(ms) : 0;
  const millis = safeMs % 1000;
  const totalSeconds = Math.floor(safeMs / 1000);
  const seconds = totalSeconds % 60;
  const totalMinutes = Math.floor(totalSeconds / 60);
  const minutes = totalMinutes % 60;
  const totalHours = Math.floor(totalMinutes / 60);
  const hours = totalHours % 24;
  const z = Math.floor(totalHours / 24) + 719468;
  const era = Math.floor((z >= 0 ? z : z - 146096) / 146097);
  const doe = z - era * 146097;
  const yoe = Math.floor((doe - Math.floor(doe / 1460) + Math.floor(doe / 36524) - Math.floor(doe / 146096)) / 365);
  let y = yoe + era * 400;
  const doy = doe - (365 * yoe + Math.floor(yoe / 4) - Math.floor(yoe / 100));
  const mp = Math.floor((5 * doy + 2) / 153);
  const d = doy - Math.floor((153 * mp + 2) / 5) + 1;
  const m = mp + (mp < 10 ? 3 : -9);
  if (m <= 2) y = y + 1;
  return (
    pad4(y) + '-' + pad2(m) + '-' + pad2(d) + 'T' +
    pad2(hours) + ':' + pad2(minutes) + ':' + pad2(seconds) + '.' + pad3(millis) + 'Z'
  );
}

function parseCrossDomains(raw) {
  const str = trimString(raw);
  if (!str) return [];
  const parts = str.split(',');
  const out = [];
  for (let i = 0; i < parts.length; i++) {
    const host = trimString(parts[i]).toLowerCase();
    if (host && host.indexOf('*') === -1 && host.indexOf('/') === -1) {
      out.push(host);
    }
  }
  return out;
}

const tenantKey = trimString(data.tenantKey);
if (!tenantKey) {
  data.gtmOnFailure();
  return;
}

// 1. Fail-closed Google Consent Mode v2 checks BEFORE loading v1.js or sending any payload
const analyticsGranted = isConsentGranted('analytics_storage') === true;
const adStorageGranted = isConsentGranted('ad_storage') === true;
const adUserDataGranted = isConsentGranted('ad_user_data') === true;
const adPersonalizationGranted = isConsentGranted('ad_personalization') === true;
const requireMarketingConsent = data.requireMarketingConsent !== false;

if (!analyticsGranted) {
  const existingState = copyFromWindow('__dcPixel');
  if (existingState && existingState.initialized === true) {
    callInWindow('dcAttribution.revoke', 'consent_withdrawn');
    setInWindow('__dcPixel', {
      initialized: false,
      site_key: tenantKey,
      consented: false
    }, true);
  }
  data.gtmOnSuccess();
  return;
}

if (requireMarketingConsent && !adStorageGranted) {
  data.gtmOnSuccess();
  return;
}

// 2. Validate HTTPS collector origin (supports default app.definedchase.com and custom 1P Stape CNAME)
const rawOrigin = trimString(data.collectorOrigin) || DEFAULT_ORIGIN;
const collectorOrigin = stripTrailingSlashes(rawOrigin);
if (collectorOrigin.indexOf('https://') !== 0 || collectorOrigin.indexOf(' ') !== -1) {
  data.gtmOnFailure();
  return;
}

const isDefaultPortalOrigin = collectorOrigin === DEFAULT_ORIGIN;
const scriptUrl = isDefaultPortalOrigin
  ? collectorOrigin + '/portal/dc-attribution/v1.js'
  : collectorOrigin + '/dc-attribution/v1.js';
const collectEndpoint = isDefaultPortalOrigin
  ? collectorOrigin + '/portal/api/v2/attribution/collect'
  : collectorOrigin + '/dc-attribution/collect';

// 3. Resolve event name
const selectedEvent = trimString(data.eventName) || 'page_view';
const resolvedEventName = selectedEvent === 'custom'
  ? trimString(data.customEventName)
  : selectedEvent;

if (!resolvedEventName) {
  data.gtmOnFailure();
  return;
}

// 4. Build strict vendor-neutral ConsentSnapshot matching /api/v2/attribution/collect
const nowMs = getTimestampMillis();
const nowIso = epochMillisToIso(nowMs);
const cmpVendor = trimString(data.cmpVendor) || 'gtm_consent_mode';
const jurisdiction = (trimString(data.jurisdiction) || 'EU').toUpperCase();

const consentSnapshot = {
  consent_receipt_id: 'gtm_' + makeString(nowMs),
  measurement_allowed: true,
  ad_storage_allowed: adStorageGranted,
  ad_user_data_allowed: adUserDataGranted,
  ad_personalization_allowed: adPersonalizationGranted,
  sale_share_opt_out: false,
  gpc_detected: false,
  cmp_vendor: cmpVendor,
  cmp_version: '2.0.0',
  jurisdiction: jurisdiction,
  receipt_timestamp: nowIso,
  revoked_at: null
};

const pagePath = trimString(getUrl('path')) || '/';
const orderId = trimString(data.orderId);
const explicitEventId = trimString(data.eventId);
const rawCurrency = trimString(data.currency).toUpperCase();
const rawValue = trimString(data.value);
const parsedValue = rawValue ? makeNumber(rawValue) : undefined;
const allowedCrossDomains = parseCrossDomains(data.allowedCrossDomains);

function dispatchPixelEvent() {
  const prevState = copyFromWindow('__dcPixel');
  const needsInit = !prevState ||
    prevState.initialized !== true ||
    prevState.site_key !== tenantKey ||
    prevState.endpoint !== collectEndpoint;

  if (needsInit) {
    const initOptions = {
      siteKey: tenantKey,
      endpoint: collectEndpoint
    };
    if (allowedCrossDomains.length > 0) {
      initOptions.allowedCrossDomains = allowedCrossDomains;
    }
    callInWindow('dcAttribution.init', initOptions);
  }

  callInWindow('dcAttribution.setConsent', consentSnapshot);

  let dedupeEventId = explicitEventId;
  if (!dedupeEventId && orderId) {
    dedupeEventId = callInWindow('dcAttribution.createDedupeEventId', resolvedEventName, orderId);
  }

  const trackOptions = {
    page_path: pagePath,
    occurred_at: nowIso
  };
  if (dedupeEventId) {
    trackOptions.event_id = makeString(dedupeEventId);
  }
  if (orderId) {
    trackOptions.transaction_id = orderId;
  }
  if (resolvedEventName === 'purchase' || resolvedEventName === 'generate_lead') {
    trackOptions.conversion_type = resolvedEventName;
  }

  const stateRecord = {
    initialized: true,
    site_key: tenantKey,
    endpoint: collectEndpoint,
    consented: true,
    last_event_name: resolvedEventName,
    last_event_id: trackOptions.event_id || null,
    last_transaction_id: orderId || null
  };
  if (parsedValue !== undefined && parsedValue === parsedValue) {
    stateRecord.last_value = parsedValue;
  }
  if (rawCurrency.length === 3) {
    stateRecord.last_currency = rawCurrency;
  }
  setInWindow('__dcPixel', stateRecord, true);

  const customHook = copyFromWindow('dcTrack');
  if (typeof customHook === 'function') {
    callInWindow('dcTrack', resolvedEventName, trackOptions);
  } else {
    callInWindow('dcAttribution.track', resolvedEventName, trackOptions);
  }

  data.gtmOnSuccess();
}

const existingTracker = copyFromWindow('dcAttribution.track');
if (typeof existingTracker === 'function') {
  dispatchPixelEvent();
} else {
  injectScript(scriptUrl, dispatchPixelEvent, data.gtmOnFailure, 'dc_attribution_v1');
}


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://app.definedchase.com/portal/dc-attribution/v1.js"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "__dcPixel"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "dcTrack"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "dcAttribution.init"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "dcAttribution.setConsent"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "dcAttribution.track"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "dcAttribution.revoke"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "dcAttribution.createDedupeEventId"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_consent",
        "versionId": "1"
      },
      "param": [
        {
          "key": "consentTypes",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "analytics_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_user_data"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_personalization"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "get_url",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urlParts",
          "value": {
            "type": 1,
            "string": "any"
          }
        },
        {
          "key": "queriesAllowed",
          "value": {
            "type": 1,
            "string": "any"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: 'Blocks script injection and marketing payload when ad_storage consent is denied'
  code: |-
    const mockData = {
      tenantKey: 'dcs_test_site',
      collectorOrigin: 'https://app.definedchase.com',
      eventName: 'purchase',
      orderId: 'ORD-1001',
      value: '149.00',
      currency: 'EUR',
      requireMarketingConsent: true
    };
    mock('isConsentGranted', (type) => type === 'analytics_storage');
    mock('getUrl', () => '/checkout/thank-you');
    mock('getTimestampMillis', () => 1765789200000);
    runCode(mockData);
    assertApi('injectScript').wasNotCalled();
    assertApi('callInWindow').wasNotCalled();
    assertApi('gtmOnSuccess').wasCalled();
- name: 'Blocks script injection when analytics_storage consent is denied'
  code: |-
    const mockData = {
      tenantKey: 'dcs_test_site',
      collectorOrigin: 'https://app.definedchase.com',
      eventName: 'page_view',
      requireMarketingConsent: false
    };
    mock('isConsentGranted', () => false);
    mock('copyFromWindow', () => undefined);
    mock('getUrl', () => '/landing');
    mock('getTimestampMillis', () => 1765789200000);
    runCode(mockData);
    assertApi('injectScript').wasNotCalled();
    assertApi('gtmOnSuccess').wasCalled();
- name: 'Injects v1.js from default Defined Chase origin and dispatches consented purchase event'
  code: |-
    const mockData = {
      tenantKey: 'dcs_test_site',
      collectorOrigin: 'https://app.definedchase.com',
      eventName: 'purchase',
      orderId: 'ORD-2042',
      value: '199.50',
      currency: 'EUR',
      eventId: 'dc_purchase_ORD-2042',
      requireMarketingConsent: true
    };
    mock('isConsentGranted', () => true);
    mock('copyFromWindow', () => undefined);
    mock('getUrl', () => '/thank-you');
    mock('getTimestampMillis', () => 1765789200000);
    mock('injectScript', (url, onSuccess) => {
      assertThat(url).isEqualTo('https://app.definedchase.com/portal/dc-attribution/v1.js');
      onSuccess();
    });
    mock('callInWindow', () => undefined);
    mock('setInWindow', () => true);
    runCode(mockData);
    assertApi('injectScript').wasCalled();
    assertApi('callInWindow').wasCalledWith('dcAttribution.init', {
      siteKey: 'dcs_test_site',
      endpoint: 'https://app.definedchase.com/portal/api/v2/attribution/collect'
    });
    assertApi('gtmOnSuccess').wasCalled();
- name: 'Supports custom first-party Stape CNAME collector origin'
  code: |-
    const mockData = {
      tenantKey: 'dcs_test_site',
      collectorOrigin: 'https://t.acme-eu.test',
      eventName: 'page_view',
      requireMarketingConsent: true
    };
    mock('isConsentGranted', () => true);
    mock('copyFromWindow', () => undefined);
    mock('getUrl', () => '/products');
    mock('getTimestampMillis', () => 1765789200000);
    mock('injectScript', (url, onSuccess) => {
      assertThat(url).isEqualTo('https://t.acme-eu.test/dc-attribution/v1.js');
      onSuccess();
    });
    mock('callInWindow', () => undefined);
    mock('setInWindow', () => true);
    runCode(mockData);
    assertApi('injectScript').wasCalled();
    assertApi('callInWindow').wasCalledWith('dcAttribution.init', {
      siteKey: 'dcs_test_site',
      endpoint: 'https://t.acme-eu.test/dc-attribution/collect'
    });
    assertApi('gtmOnSuccess').wasCalled();
- name: 'Fails closed on insecure non-HTTPS collector origin'
  code: |-
    const mockData = {
      tenantKey: 'dcs_test_site',
      collectorOrigin: 'http://insecure.example.com',
      eventName: 'page_view',
      requireMarketingConsent: true
    };
    mock('isConsentGranted', () => true);
    mock('getUrl', () => '/');
    mock('getTimestampMillis', () => 1765789200000);
    runCode(mockData);
    assertApi('injectScript').wasNotCalled();
    assertApi('gtmOnFailure').wasCalled();


___NOTES___

Defined Chase First-Party Pixel — Web GTM Community Template (v1.0.0).
Maintained by Defined Chase (https://app.definedchase.com).

