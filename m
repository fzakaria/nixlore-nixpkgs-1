From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python312Packages.w3lib: 2.2.1 -> 2.3.1, python312Packages.playwrightcapture: 1.27.6 -> 1.27.7, python312Packages.lacuscore: 1.12.8 -> 1.12.9
Date: Wed, 05 Feb 2025 10:44:26 +0000
Message-ID: <379560.c2636373379@nixpkgs.nixlore.dev>
In-Reply-To: <379560@nixpkgs.nixlore.dev>
References: <379560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379560#issuecomment-2636373379
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 379560`

---
### `x86_64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- khoj
- khoj.dist
- krr
- krr.dist
- python312Packages.parsedmarc
- python312Packages.parsedmarc.dist
- python312Packages.prometrix
- python312Packages.prometrix.dist
- python313Packages.parsedmarc
- python313Packages.parsedmarc.dist
- python313Packages.prometrix
- python313Packages.prometrix.dist

  :x: 20 packages failed to build:

- cewler
- cewler.dist
- python312Packages.scrapy
- python312Packages.scrapy-deltafetch
- python312Packages.scrapy-deltafetch.dist
- python312Packages.scrapy-fake-useragent
- python312Packages.scrapy-fake-useragent.dist
- python312Packages.scrapy-splash
- python312Packages.scrapy-splash.dist
- python312Packages.scrapy.dist
- python313Packages.gruut
- python313Packages.gruut.dist
- python313Packages.scrapy
- python313Packages.scrapy-deltafetch
- python313Packages.scrapy-deltafetch.dist
- python313Packages.scrapy-fake-useragent
- python313Packages.scrapy-fake-useragent.dist
- python313Packages.scrapy-splash
- python313Packages.scrapy-splash.dist
- python313Packages.scrapy.dist

  :white_check_mark: 146 packages built:

- aws-sam-cli
- aws-sam-cli.dist
- csvs-to-sqlite
- csvs-to-sqlite.dist
- gruut (python312Packages.gruut)
- gruut.dist (python312Packages.gruut.dist)
- home-assistant-cli
- home-assistant-cli.dist
- home-assistant-component-tests.gdacs
- home-assistant-component-tests.geo_rss_events
- home-assistant-component-tests.ign_sismologia
- home-assistant-component-tests.qld_bushfire
- home-assistant-component-tests.renault
- home-assistant-component-tests.unifiprotect
- hydrus
- hydrus.doc
- invoice2data
- invoice2data.dist
- komikku
- lacus
- lacus.dist
- marge-bot
- marge-bot.dist
- mealie
- mealie.dist
- paperless-ngx
- parsedmarc
- parsedmarc.dist
- python312Packages.aio-georss-client
- python312Packages.aio-georss-client.dist
- python312Packages.aio-georss-gdacs
- python312Packages.aio-georss-gdacs.dist
- python312Packages.asf-search
- python312Packages.asf-search.dist
- python312Packages.dateparser
- python312Packages.dateparser.dist
- python312Packages.extruct
- python312Packages.extruct.dist
- python312Packages.georss-client
- python312Packages.georss-client.dist
- python312Packages.georss-generic-client
- python312Packages.georss-generic-client.dist
- python312Packages.georss-ign-sismologia-client
- python312Packages.georss-ign-sismologia-client.dist
- python312Packages.georss-ingv-centro-nazionale-terremoti-client
- python312Packages.georss-ingv-centro-nazionale-terremoti-client.dist
- python312Packages.georss-nrcan-earthquakes-client
- python312Packages.georss-nrcan-earthquakes-client.dist
- python312Packages.georss-qld-bushfire-alert-client
- python312Packages.georss-qld-bushfire-alert-client.dist
- python312Packages.georss-tfs-incidents-client
- python312Packages.georss-tfs-incidents-client.dist
- python312Packages.georss-wa-dfes-client
- python312Packages.georss-wa-dfes-client.dist
- python312Packages.htmldate
- python312Packages.htmldate.dist
- python312Packages.itemloaders
- python312Packages.itemloaders.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.maya
- python312Packages.maya.dist
- python312Packages.parsel
- python312Packages.parsel.dist
- python312Packages.playwrightcapture
- python312Packages.playwrightcapture.dist
- python312Packages.prometheus-api-client
- python312Packages.prometheus-api-client.dist
- python312Packages.python-binance
- python312Packages.python-binance.dist
- python312Packages.recipe-scrapers
- python312Packages.recipe-scrapers.dist
- python312Packages.renault-api
- python312Packages.renault-api.dist
- python312Packages.secure
- python312Packages.secure.dist
- python312Packages.trafilatura
- python312Packages.trafilatura.dist
- python312Packages.uiprotect
- python312Packages.uiprotect.dist
- python312Packages.w3lib
- python312Packages.w3lib.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python313Packages.aio-georss-client
- python313Packages.aio-georss-client.dist
- python313Packages.aio-georss-gdacs
- python313Packages.aio-georss-gdacs.dist
- python313Packages.dateparser
- python313Packages.dateparser.dist
- python313Packages.extruct
- python313Packages.extruct.dist
- python313Packages.georss-client
- python313Packages.georss-client.dist
- python313Packages.georss-generic-client
- python313Packages.georss-generic-client.dist
- python313Packages.georss-ign-sismologia-client
- python313Packages.georss-ign-sismologia-client.dist
- python313Packages.georss-ingv-centro-nazionale-terremoti-client
- python313Packages.georss-ingv-centro-nazionale-terremoti-client.dist
- python313Packages.georss-nrcan-earthquakes-client
- python313Packages.georss-nrcan-earthquakes-client.dist
- python313Packages.georss-qld-bushfire-alert-client
- python313Packages.georss-qld-bushfire-alert-client.dist
- python313Packages.georss-tfs-incidents-client
- python313Packages.georss-tfs-incidents-client.dist
- python313Packages.georss-wa-dfes-client
- python313Packages.georss-wa-dfes-client.dist
- python313Packages.htmldate
- python313Packages.htmldate.dist
- python313Packages.itemloaders
- python313Packages.itemloaders.dist
- python313Packages.maya
- python313Packages.maya.dist
- python313Packages.parsel
- python313Packages.parsel.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.prometheus-api-client
- python313Packages.prometheus-api-client.dist
- python313Packages.python-binance
- python313Packages.python-binance.dist
- python313Packages.recipe-scrapers
- python313Packages.recipe-scrapers.dist
- python313Packages.renault-api
- python313Packages.renault-api.dist
- python313Packages.secure
- python313Packages.secure.dist
- python313Packages.trafilatura
- python313Packages.trafilatura.dist
- python313Packages.uiprotect
- python313Packages.uiprotect.dist
- python313Packages.w3lib
- python313Packages.w3lib.dist
- tandoor-recipes
- tts
- tts.dist
- undertime
- undertime.dist
- unifi-protect-backup
- unifi-protect-backup.dist
- weblate
- weblate.dist
- weblate.static
- webmacs
- webmacs.dist
