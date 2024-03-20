From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.parsel: 1.8.1 -> 1.9.0
Date: Wed, 20 Mar 2024 07:32:02 +0000
Message-ID: <296360.c2008948967@nixpkgs.nixlore.dev>
In-Reply-To: <296360@nixpkgs.nixlore.dev>
References: <296360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296360#issuecomment-2008948967
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 296360` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  12 packages failed to build:

- khoj
- khoj.dist
- python312Packages.flask-common
- python312Packages.flask-common.dist
- python312Packages.maya
- python312Packages.maya.dist
- python312Packages.scrapy-deltafetch
- python312Packages.scrapy-deltafetch.dist
- python312Packages.secure
- python312Packages.secure.dist
- tts
- tts.dist

  142 packages built:

- aws-sam-cli
- aws-sam-cli.dist
- csvs-to-sqlite
- csvs-to-sqlite.dist
- gruut (python311Packages.gruut)
- gruut.dist (python311Packages.gruut.dist)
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
- krr
- krr.dist
- marge-bot
- marge-bot.dist
- paperless-ngx
- parsedmarc (python311Packages.parsedmarc)
- parsedmarc.dist (python311Packages.parsedmarc.dist)
- python311Packages.aio-georss-client
- python311Packages.aio-georss-client.dist
- python311Packages.aio-georss-gdacs
- python311Packages.aio-georss-gdacs.dist
- python311Packages.asf-search
- python311Packages.asf-search.dist
- python311Packages.dateparser
- python311Packages.dateparser.dist
- python311Packages.dsnap
- python311Packages.dsnap.dist
- python311Packages.flask-common
- python311Packages.flask-common.dist
- python311Packages.georss-client
- python311Packages.georss-client.dist
- python311Packages.georss-generic-client
- python311Packages.georss-generic-client.dist
- python311Packages.georss-ign-sismologia-client
- python311Packages.georss-ign-sismologia-client.dist
- python311Packages.georss-ingv-centro-nazionale-terremoti-client
- python311Packages.georss-ingv-centro-nazionale-terremoti-client.dist
- python311Packages.georss-nrcan-earthquakes-client
- python311Packages.georss-nrcan-earthquakes-client.dist
- python311Packages.georss-qld-bushfire-alert-client
- python311Packages.georss-qld-bushfire-alert-client.dist
- python311Packages.georss-tfs-incidents-client
- python311Packages.georss-tfs-incidents-client.dist
- python311Packages.georss-wa-dfes-client
- python311Packages.georss-wa-dfes-client.dist
- python311Packages.htmldate
- python311Packages.htmldate.dist
- python311Packages.itemloaders
- python311Packages.itemloaders.dist
- python311Packages.maya
- python311Packages.maya.dist
- python311Packages.parsel
- python311Packages.parsel.dist
- python311Packages.prometheus-api-client
- python311Packages.prometheus-api-client.dist
- python311Packages.prometrix
- python311Packages.prometrix.dist
- python311Packages.python-binance
- python311Packages.python-binance.dist
- python311Packages.pyunifiprotect
- python311Packages.pyunifiprotect.dist
- python311Packages.renault-api
- python311Packages.renault-api.dist
- python311Packages.scrapy
- python311Packages.scrapy-deltafetch
- python311Packages.scrapy-deltafetch.dist
- python311Packages.scrapy-fake-useragent
- python311Packages.scrapy-fake-useragent.dist
- python311Packages.scrapy-splash
- python311Packages.scrapy-splash.dist
- python311Packages.scrapy.dist
- python311Packages.secure
- python311Packages.secure.dist
- python311Packages.trafilatura
- python311Packages.trafilatura.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
- python312Packages.aio-georss-client
- python312Packages.aio-georss-client.dist
- python312Packages.aio-georss-gdacs
- python312Packages.aio-georss-gdacs.dist
- python312Packages.asf-search
- python312Packages.asf-search.dist
- python312Packages.dateparser
- python312Packages.dateparser.dist
- python312Packages.dsnap
- python312Packages.dsnap.dist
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
- python312Packages.gruut
- python312Packages.gruut.dist
- python312Packages.htmldate
- python312Packages.htmldate.dist
- python312Packages.itemloaders
- python312Packages.itemloaders.dist
- python312Packages.parsel
- python312Packages.parsel.dist
- python312Packages.prometheus-api-client
- python312Packages.prometheus-api-client.dist
- python312Packages.prometrix
- python312Packages.prometrix.dist
- python312Packages.python-binance
- python312Packages.python-binance.dist
- python312Packages.pyunifiprotect
- python312Packages.pyunifiprotect.dist
- python312Packages.renault-api
- python312Packages.renault-api.dist
- python312Packages.scrapy
- python312Packages.scrapy-fake-useragent
- python312Packages.scrapy-fake-useragent.dist
- python312Packages.scrapy-splash
- python312Packages.scrapy-splash.dist
- python312Packages.scrapy.dist
- python312Packages.trafilatura
- python312Packages.trafilatura.dist
- unifi-protect-backup
- unifi-protect-backup.dist
- webmacs
- webmacs.dist
