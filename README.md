<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=redfin-scraper"><img src="images/banner.png" alt="Redfin Scraper API by Piloterr – scrape Redfin data as JSON" width="100%"></a>
</p>

# Redfin Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=redfin-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Redfin Scraper API** lets you extract public data from Redfin as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Redfin Property API** — Get one for-sale Redfin home by URL: price, beds, baths, area, location, listing tags and remarks, to follow a listing and its status.
- **Redfin Search API** — Homes for sale on Redfin from a city, neighborhood or county link: price, size, address, coordinates, remarks and listing URL, page by page.

Use it for property price monitoring, market analytics, investment sourcing or rental yield models.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Redfin Property API](#redfin-property-api) | `/v2/redfin/property` | 100 | Get one for-sale Redfin home by URL |
| [Redfin Search API](#redfin-search-api) | `/v2/redfin/search` | 100 | Homes for sale on Redfin from a city, neighborhood or county link |

## Table of contents

- [How it works](#how-it-works)
- [Redfin Property API](#redfin-property-api)
- [Redfin Search API](#redfin-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=redfin-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Redfin Property API

Get one for-sale Redfin home by URL: price, beds, baths, area, location, listing tags and remarks, to follow a listing and its status.

`GET | POST https://api.piloterr.com/v2/redfin/property` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Home URL on redfin.com, preferably the url returned by Redfin Search. |
| `region_id` | number | — | Redfin market number, needed when the URL does not contain it. The example is Seattle. |
| `region_type` | number | — | Kind of market, needed with region_id: 6 city, 1 neighborhood, 5 county. |
| `return_page_source` | boolean | — | Return the raw market feed in a result field instead of the parsed home. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/redfin/property",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.redfin.com/WA/Seattle/3627-Gilman-Ave-W-98199/home/45464378?region_id=16163&region_type=6",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type RedfinProperty = {
  hoa?: number;
  url?: string;
  zip?: string;
  beds?: number;
  city?: string;
  sqft?: number;
  unit?: unknown;
  baths?: number;
  price?: number;
  state?: string;
  mls_id?: string;
  status?: string;
  street?: string;
  remarks?: string;
  latitude?: number;
  lot_size?: number;
  is_redfin?: boolean;
  key_facts?: string[];
  longitude?: number;
  agent_name?: unknown;
  listing_id?: number;
  open_house?: unknown;
  year_built?: number;
  broker_name?: unknown;
  has_3d_tour?: boolean;
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "https://www.redfin.com/WA/Seattle/3627-Gilman-Ave-W-98199/home/45464378?region_id=16163&region_type=6",
});

const response = await fetch(`https://api.piloterr.com/v2/redfin/property?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as RedfinProperty;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/redfin/property
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.redfin.com/WA/Seattle/3627-Gilman-Ave-W-98199/home/45464378?region_id=16163&region_type=6"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "hoa": null,
  "url": "https://www.redfin.com/WA/Seattle/3627-Gilman-Ave-W-98199/home/45464378?region_id=16163&region_type=6",
  "zip": "98199",
  "beds": 3,
  "city": "Seattle",
  "sqft": 1280,
  "unit": null,
  "baths": 3,
  "price": 675000,
  "state": "WA",
  "mls_id": "2264016246149763185",
  "status": "Coming Soon",
  "street": "3627 Gilman Ave W",
  "remarks": "From a private perch above the street, this bright, modern home offers a sophisticated retreat with a wonderful layout. The heart of the …",
  "latitude": 47.652958,
  "lot_size": 1340,
  "is_redfin": false,
  "key_facts": [
    "Cozy gas fireplace",
    "Native plantings"
  ],
  "longitude": -122.384199,
  "agent_name": null,
  "listing_id": 229113953,
  "open_house": null,
  "year_built": 2016,
  "broker_name": null,
  "has_3d_tour": false
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `hoa` | number | Homeowners association fee, or null. |
| `url` | string | Home URL with its market. |
| `zip` | string | ZIP code. |
| `beds` | integer | Number of bedrooms. |
| `city` | string | City. |
| `sqft` | integer | Living area in square feet. |
| `unit` | null | Unit number, or null. |
| `baths` | integer | Number of bathrooms. |
| `price` | integer | Asking price in US dollars, or null. |
| `state` | string | State code. |
| `mls_id` | string | MLS number. |
| `status` | string | Listing status. |
| `street` | string | Street address. |
| `remarks` | string | Listing text, possibly cut short. |
| `latitude` | number | Latitude. |
| `lot_size` | integer | Lot area in square feet, or null. |
| `is_redfin` | boolean | Listed by Redfin. |
| `key_facts` | string[] | Highlighted facts. |
| `longitude` | number | Longitude. |
| `agent_name` | null | Listing agent name, or null. |
| `listing_id` | integer | Redfin listing number. |
| `open_house` | null | Open house event name, or null. |
| `year_built` | integer | Year of construction. |
| `broker_name` | null | Listing broker name, or null. |
| `has_3d_tour` | boolean | Has a 3D tour. |

## Redfin Search API

Homes for sale on Redfin from a city, neighborhood or county link: price, size, address, coordinates, remarks and listing URL, page by page.

`GET | POST https://api.piloterr.com/v2/redfin/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Redfin for-sale link for a city, neighborhood or county. A home link, a zip link or a /filter/ link returns 400. |
| `page` | number | — | Page of the for-sale feed, from 1. It overrides a page already in the link. Without it, the page in the link is used, otherwise 1. |
| `return_page_source` | boolean | — | Set to true to get the raw feed text in a result field instead of parsed listings. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/redfin/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.redfin.com/city/16163/WA/Seattle",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type RedfinSearch = {
  results?: {
    hoa?: unknown;
    url?: string;
    zip?: string;
    beds?: number;
    city?: string;
    sqft?: number;
    unit?: string;
    baths?: number;
    price?: number;
    state?: string;
    mls_id?: string;
    status?: string;
    street?: string;
    remarks?: string;
    latitude?: number;
    lot_size?: unknown;
    is_redfin?: boolean;
    key_facts?: string[];
    longitude?: number;
    agent_name?: unknown;
    listing_id?: number;
    open_house?: unknown;
    year_built?: number;
    broker_name?: unknown;
    has_3d_tour?: boolean;
    [key: string]: unknown;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "https://www.redfin.com/city/16163/WA/Seattle",
});

const response = await fetch(`https://api.piloterr.com/v2/redfin/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as RedfinSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/redfin/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.redfin.com/city/16163/WA/Seattle"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "hoa": null,
      "url": "https://www.redfin.com/WA/Seattle/2607-Western-Ave-98121/unit-405/home/40830?region_id=16163&region_type=6",
      "zip": "98121",
      "beds": 0,
      "city": "Seattle",
      "sqft": 447,
      "unit": "#405",
      "baths": 1,
      "price": 269950,
      "state": "WA",
      "mls_id": "2262649589861835113",
      "status": "Coming Soon",
      "street": "2607 Western Ave #405",
      "remarks": "Extraordinary gem! Rarely do studios come on with westerly sunset views, beautifully updated with a custom Murphy bed, gas FP for ambianc…",
      "latitude": 47.6146438,
      "lot_size": null,
      "is_redfin": false,
      "key_facts": [
        "Custom murphy bed",
        "Gas fp"
      ],
      "longitude": -122.3509796,
      "agent_name": null,
      "listing_id": 229082441,
      "open_house": null,
      "year_built": 2002,
      "broker_name": null,
      "has_3d_tour": false
    },
    {
      "hoa": null,
      "url": "https://www.redfin.com/WA/Seattle/2201-3rd-Ave-98121/unit-1606/home/51958?region_id=16163&region_type=6",
      "zip": "98121",
      "beds": 1,
      "city": "Seattle",
      "sqft": 572,
      "unit": "#1606",
      "baths": 1,
      "price": 219000,
      "state": "WA",
      "mls_id": "2261382336899842209",
      "status": "Coming Soon",
      "street": "2201 3rd Ave #1606",
      "remarks": "First Look opportunity to see this incredible, immaculate spectacular one bedroom SE corner home with magical city & Space Needle views! …",
      "latitude": 47.613898,
      "lot_size": null,
      "is_redfin": false,
      "key_facts": [
        "Built-in drawers",
        "Club room"
      ],
      "longitude": -122.344043,
      "agent_name": null,
      "listing_id": 228965721,
      "open_house": null,
      "year_built": 1979,
      "broker_name": null,
      "has_3d_tour": false
    }
  ],
  "pagination": {
    "next": "https://www.redfin.com/city/16163/WA/Seattle/page-2",
    "page": 1,
    "per_page": 40,
    "total_pages": null,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Listings of the page: identifiers, URL, status, price, size, address, coordinates, property type, remarks, tags, agent and broker names, photo count. |
| `results[].hoa` | null |  |
| `results[].url` | string |  |
| `results[].zip` | string |  |
| `results[].beds` | integer |  |
| `results[].city` | string |  |
| `results[].sqft` | integer |  |
| `results[].unit` | string |  |
| `results[].baths` | integer |  |
| `results[].price` | integer |  |
| `results[].state` | string |  |
| `results[].mls_id` | string |  |
| `results[].status` | string |  |
| `results[].street` | string |  |
| `results[].remarks` | string |  |
| `results[].latitude` | number |  |
| `results[].lot_size` | null |  |
| `results[].is_redfin` | boolean |  |
| `results[].key_facts` | string[] |  |
| `results[].longitude` | number |  |
| `results[].agent_name` | null |  |
| `results[].listing_id` | integer |  |
| `results[].open_house` | null |  |
| `results[].year_built` | integer |  |
| `results[].broker_name` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Property | Search |
|---|---|---|
| cURL (Bash) | [`property`](examples/curl/property.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`property`](examples/php/property.php) | [`search`](examples/php/search.php) |
| C# | [`property`](examples/csharp/Property.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`property`](examples/go/property.go) | [`search`](examples/go/search.go) |
| Java | [`property`](examples/java/PropertyExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`property`](examples/ruby/property.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`property`](examples/nodejs/property.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Price monitoring** — Track asking prices and price drops per area.
- **Market analytics** — Measure inventory, days on market and price per m² / sqft.
- **Investment sourcing** — Detect undervalued properties as soon as they are listed.
- **Rental yield models** — Combine sale and rent listings to estimate yields.
- **Proptech products** — Power portals, valuation tools and alerts with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Redfin plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=redfin-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Redfin?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/redfin/property` **100**, `/v2/redfin/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=redfin-scraper) for plans.

### What data does the Redfin API return?

Each endpoint returns structured JSON: **Redfin Property** — `hoa`, `url`, `zip`, `beds`, `city`, `sqft`; **Redfin Search** — `results[]`, `results[].hoa`, `results[].url`, `results[].zip`, `results[].beds`, `results[].city`.

### How do I paginate Redfin results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Can I get the raw HTML instead of JSON?

Yes. Set `return_page_source=true` and the response becomes `{"result": "..."}` with the page source.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Apartments Scraper API](https://github.com/piloterr/apartments-scraper)
- [Argenprop Scraper API](https://github.com/piloterr/argenprop-scraper)
- [Centris Scraper API](https://github.com/piloterr/centris-scraper)
- [Daft Scraper API](https://github.com/piloterr/daft-scraper)
- [Domain.com.au Scraper API](https://github.com/piloterr/domaincomau-scraper)
- [Fotocasa Scraper API](https://github.com/piloterr/fotocasa-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=redfin-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=redfin-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=redfin-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=redfin-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Redfin is a trademark of its respective owner. This repository is not affiliated with or endorsed by Redfin. Examples are released under the MIT license.</sub>
