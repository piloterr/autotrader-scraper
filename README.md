<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=autotrader-scraper"><img src="images/banner.png" alt="Autotrader Scraper API by Piloterr – scrape Autotrader data as JSON" width="100%"></a>
</p>

# Autotrader Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=autotrader-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Autotrader Scraper API** lets you extract public data from Autotrader as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Autotrader Ad API** — AutoTrader UK ad API: send a car-details URL and get the title, price, specifications, photos, description and seller phone as JSON.
- **Autotrader Search API** — Read an Autotrader UK car search URL and get the listings with price, mileage, year, location, seller type, photos and pagination.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Autotrader Ad API](#autotrader-ad-api) | `/v2/autotrader/ad` | 200 | AutoTrader UK ad API |
| [Autotrader Search API](#autotrader-search-api) | `/v2/autotrader/search` | 200 | Read an Autotrader UK car search URL and get the listings with price, mileage, year, location, seller type, photos and pagination. |

## Table of contents

- [How it works](#how-it-works)
- [Autotrader Ad API](#autotrader-ad-api)
- [Autotrader Search API](#autotrader-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=autotrader-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Autotrader Ad API

AutoTrader UK ad API: send a car-details URL and get the title, price, specifications, photos, description and seller phone as JSON.

`GET | POST https://api.piloterr.com/v2/autotrader/ad` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full URL of an AutoTrader UK car advert. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/autotrader/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.autotrader.co.uk/car-details/202612198854439",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AutotraderAd = {
  id?: string;
  url?: string;
  image?: string;
  price?: string;
  title?: string;
  images?: string[];
  seller?: {
    name?: unknown;
    type?: unknown;
    phone?: string;
    rating?: unknown;
    location?: unknown;
  };
  subtitle?: unknown;
  description?: string;
  price_amount?: number;
  specifications?: {
    doors?: string;
    seats?: string;
    engine?: string;
    gearbox?: string;
    mileage?: string;
    body_type?: string;
    fuel_type?: string;
    body_colour?: string;
    registration?: string;
    emission_class?: string;
  };
  reserve_available?: boolean;
};

const params = new URLSearchParams({
  "query": "https://www.autotrader.co.uk/car-details/202612198854439",
});

const response = await fetch(`https://api.piloterr.com/v2/autotrader/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AutotraderAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/autotrader/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.autotrader.co.uk/car-details/202612198854439"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "202612198854439",
  "url": "https://www.autotrader.co.uk/car-details/202612198854439",
  "image": "https://m.atcdn.co.uk/a/media/w800/0d97b20db8454245b17058566f7b4dfb.jpg",
  "price": "£8,349",
  "title": "2022 Ford Fiesta",
  "images": [
    "https://m.atcdn.co.uk/a/media/w800/0d97b20db8454245b17058566f7b4dfb.jpg",
    "https://m.atcdn.co.uk/a/media/w600/f9b4180db6014fd087fab336de4f3d92.jpg"
  ],
  "seller": {
    "name": null,
    "type": null,
    "phone": "example",
    "rating": null,
    "location": null
  },
  "subtitle": null,
  "description": "Satellite Navigation , Apple Car Play and Android Auto Front and Rear Parking Sensors , Reversing Camera One Owner , Full Main Dealer His…",
  "price_amount": 8349,
  "specifications": {
    "doors": "5",
    "seats": "5",
    "engine": "1.0L",
    "gearbox": "Manual",
    "mileage": "53,385 miles",
    "body_type": "Hatchback",
    "fuel_type": "Petrol",
    "body_colour": "Grey",
    "registration": "2022 (22 reg)",
    "emission_class": "Euro 6"
  },
  "reserve_available": false
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Advert number taken from the URL. |
| `url` | string | Requested URL without its query string. |
| `image` | string | First photo URL. |
| `price` | string | Price as shown, with the currency sign. |
| `title` | string | Year, make and model. |
| `images` | string[] | Photo URLs. |
| `seller` | object | name, location, rating and type (each can be null), plus phone when shown. |
| `seller.name` | null |  |
| `seller.type` | null |  |
| `seller.phone` | string |  |
| `seller.rating` | null |  |
| `seller.location` | null |  |
| `subtitle` | null | Version line under the title, or null. |
| `description` | string | Seller description text. |
| `price_amount` | integer | Price as a whole number of pounds. |
| `specifications` | object | Overview table: mileage, registration, fuel_type, engine, gearbox and other rows present on the page. |
| `specifications.doors` | string |  |
| `specifications.seats` | string |  |
| `specifications.engine` | string |  |
| `specifications.gearbox` | string |  |
| `specifications.mileage` | string |  |
| `specifications.body_type` | string |  |
| `specifications.fuel_type` | string |  |
| `specifications.body_colour` | string |  |
| `specifications.registration` | string |  |

## Autotrader Search API

Read an Autotrader UK car search URL and get the listings with price, mileage, year, location, seller type, photos and pagination.

`GET | POST https://api.piloterr.com/v2/autotrader/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Car search URL copied from autotrader.co.uk, with its filters. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/autotrader/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.autotrader.co.uk/car-search?postcode=SW1A1AA&make=Ford",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AutotraderSearch = {
  results?: {
    id?: string;
    url?: string;
    year?: string;
    image?: string;
    price?: string;
    title?: string;
    images?: string[];
    mileage?: string;
    location?: string;
    subtitle?: string;
    seller_type?: string;
    price_amount?: number;
    attention_grabber?: string;
  }[];
  pagination?: {
    next?: number;
    current?: number;
    next_url?: string;
    per_page?: number;
    total_count?: number;
    total_pages?: number;
    has_next_page?: boolean;
  };
};

const params = new URLSearchParams({
  "query": "https://www.autotrader.co.uk/car-search?postcode=SW1A1AA&make=Ford",
});

const response = await fetch(`https://api.piloterr.com/v2/autotrader/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AutotraderSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/autotrader/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.autotrader.co.uk/car-search?postcode=SW1A1AA&make=Ford"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "202612228916734",
      "url": "https://www.autotrader.co.uk/car-details/202612228916734?journey=FEATURED_LISTING_JOURNEY&sort=relevance&twcs=true&searchId=e23945c4-d204…",
      "year": "2013 (13 reg)",
      "image": "https://m.atcdn.co.uk/a/media/w480/0eab8132c0b944abaef0982a4c9f60f2.jpg",
      "price": "£2,350",
      "title": "Ford Fiesta1.25 Zetec Euro 5 3dr",
      "images": [
        "https://m.atcdn.co.uk/a/media/w480/0eab8132c0b944abaef0982a4c9f60f2.jpg",
        "https://m.atcdn.co.uk/a/media/w480/04fbfe39237943b2b7a64ddacfedf9ce.jpg"
      ],
      "mileage": "112,927 miles",
      "location": "Nuneaton",
      "subtitle": "1.25 Zetec Euro 5 3dr",
      "seller_type": "dealer",
      "price_amount": 2350,
      "attention_grabber": "12 MONTHS MOT"
    },
    {
      "id": "202612278992461",
      "url": "https://www.autotrader.co.uk/car-details/202612278992461?sort=relevance&searchId=e23945c4-d204-4571-9643-d3435480e07b&make=Ford&page=1&po…",
      "year": "2023 (23 reg)",
      "image": "https://m.atcdn.co.uk/a/media/w480/05cc6fcd51534b729056ffa06c716dc2.jpg",
      "price": "£9,999",
      "title": "Ford Focus1.0T EcoBoost MHEV ST-Line X DCT Euro 6 (s/s) 5dr",
      "images": [
        "https://m.atcdn.co.uk/a/media/w480/05cc6fcd51534b729056ffa06c716dc2.jpg",
        "https://m.atcdn.co.uk/a/media/w480/6c21fabc182b48f6bb5d7f0f17ec7759.jpg"
      ],
      "mileage": "52,695 miles",
      "location": "Ilford",
      "subtitle": "1.0T EcoBoost MHEV ST-Line X DCT Euro 6 (s/s) 5dr",
      "seller_type": "dealer",
      "price_amount": 9999,
      "attention_grabber": "0 Previous Owner - FSH-New MOT"
    }
  ],
  "pagination": {
    "next": 2,
    "current": 1,
    "next_url": "https://www.autotrader.co.uk/car-search?page=2",
    "per_page": 26,
    "total_count": 38449,
    "total_pages": 1479,
    "has_next_page": true
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Listings on the page, each with id, title, subtitle, attention_grabber, price, price_amount, mileage, year, seller_type, location, url, images and image. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].year` | string |  |
| `results[].image` | string |  |
| `results[].price` | string |  |
| `results[].title` | string |  |
| `results[].images` | string[] |  |
| `results[].mileage` | string |  |
| `results[].location` | string |  |
| `results[].subtitle` | string |  |
| `results[].seller_type` | string |  |
| `results[].price_amount` | integer |  |
| `results[].attention_grabber` | string |  |
| `pagination` | object | current, total_pages, total_count, per_page, has_next_page, next (next page number) and next_url. |
| `pagination.next` | integer |  |
| `pagination.current` | integer |  |
| `pagination.next_url` | string |  |
| `pagination.per_page` | integer |  |
| `pagination.total_count` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.has_next_page` | boolean |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Autotrader plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=autotrader-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Autotrader?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/autotrader/ad` **200**, `/v2/autotrader/search` **200**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=autotrader-scraper) for plans.

### What data does the Autotrader API return?

Each endpoint returns structured JSON: **Autotrader Ad** — `id`, `url`, `image`, `price`, `title`, `images`; **Autotrader Search** — `results[]`, `results[].id`, `results[].url`, `results[].year`, `results[].image`, `results[].price`.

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

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=autotrader-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=autotrader-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=autotrader-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=autotrader-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Autotrader is a trademark of its respective owner. This repository is not affiliated with or endorsed by Autotrader. Examples are released under the MIT license.</sub>
