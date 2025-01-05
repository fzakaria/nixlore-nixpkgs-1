From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] treewide: replace `git` with `gitMinimal`
Date: Sun, 05 Jan 2025 00:07:43 +0000
Message-ID: <370895.c2571446359@nixpkgs.nixlore.dev>
In-Reply-To: <370895@nixpkgs.nixlore.dev>
References: <370895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370895#issuecomment-2571446359
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370895`

---
### `x86_64-linux`

  :fast_forward: 9 packages marked as broken and skipped:

- fluffychat
- fluffychat-web
- fluffychat-web.pubcache
- fluffychat.debug
- fluffychat.pubcache
- froide
- froide.dist
- python312Packages.froide
- python312Packages.froide.dist

  :x: 48 packages failed to build:

- expidus.calculator
- expidus.calculator.debug
- expidus.calculator.pubcache
- expidus.file-manager
- expidus.file-manager.debug
- expidus.file-manager.pubcache
- flutterPackages-source.v3_19
- python312Packages.batchspawner
- python312Packages.batchspawner.dist
- python312Packages.dockerspawner
- python312Packages.dockerspawner.dist
- python312Packages.jupyterhub
- python312Packages.jupyterhub-ldapauthenticator
- python312Packages.jupyterhub-ldapauthenticator.dist
- python312Packages.jupyterhub-systemdspawner
- python312Packages.jupyterhub-systemdspawner.dist
- python312Packages.jupyterhub-tmpauthenticator
- python312Packages.jupyterhub-tmpauthenticator.dist
- python312Packages.jupyterhub.dist
- python312Packages.oauthenticator
- python312Packages.oauthenticator.dist
- python312Packages.reflex
- python312Packages.reflex.dist
- python313Packages.batchspawner
- python313Packages.batchspawner.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.dockerspawner
- python313Packages.dockerspawner.dist
- python313Packages.gftools
- python313Packages.gftools.dist
- python313Packages.jupyterhub
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.jupyterhub-ldapauthenticator.dist
- python313Packages.jupyterhub-systemdspawner
- python313Packages.jupyterhub-systemdspawner.dist
- python313Packages.jupyterhub-tmpauthenticator
- python313Packages.jupyterhub-tmpauthenticator.dist
- python313Packages.jupyterhub.dist
- python313Packages.notobuilder
- python313Packages.notobuilder.dist
- python313Packages.oauthenticator
- python313Packages.oauthenticator.dist
- python313Packages.reflex
- python313Packages.reflex.dist
- quickgui
- quickgui.debug
- quickgui.pubcache

  :white_check_mark: 189 packages built:

- biome
- bloomeetunes
- bloomeetunes.debug
- bloomeetunes.pubcache
- butterfly
- butterfly.debug
- butterfly.pubcache
- cargo-llvm-cov
- changedetection-io
- changedetection-io.dist
- commafeed
- commitizen (python312Packages.commitizen)
- commitizen.dist (python312Packages.commitizen.dist)
- cwtch-ui
- cwtch-ui.debug
- cwtch-ui.pubcache
- databricks-cli
- ente-auth
- ente-auth.debug
- ente-auth.pubcache
- evolve-core
- evolve-core.debug
- evolve-core.pubcache
- finamp
- finamp.debug
- finamp.pubcache
- firmware-updater
- firmware-updater.debug
- firmware-updater.pubcache
- flclash
- flclash.debug
- flclash.pubcache
- flet-client-flutter
- flet-client-flutter.debug
- flet-client-flutter.pubcache
- flutter (flutter327 ,flutterPackages-bin.stable ,flutterPackages-bin.v3_27 ,flutterPackages.stable ,flutterPackages.v3_27)
- flutter319 (flutterPackages-bin.v3_19 ,flutterPackages.v3_19)
- flutter324 (flutterPackages-bin.v3_24 ,flutterPackages.v3_24)
- flutter326 (flutterPackages-bin.beta ,flutterPackages-bin.v3_26 ,flutterPackages.beta ,flutterPackages.v3_26)
- flutterPackages-source.beta (flutterPackages-source.v3_26)
- flutterPackages-source.v3_27 (flutterPackages-source.stable)
- flutterPackages-source.v3_24
- font-v (python312Packages.font-v)
- font-v.dist (python312Packages.font-v.dist)
- fontbakery (python312Packages.fontbakery)
- fontbakery.dist (python312Packages.fontbakery.dist)
- github-runner
- gitstatus
- glitter
- harmony-music
- harmony-music.debug
- harmony-music.pubcache
- hiddify-app
- hiddify-app.debug
- hiddify-app.pubcache
- hover
- intiface-central
- intiface-central.debug
- intiface-central.pubcache
- jhentai
- jhentai.debug
- jhentai.pubcache
- kazumi
- kazumi.debug
- kazumi.pubcache
- ko
- lacus
- lacus.dist
- localsend
- localsend.debug
- localsend.pubcache
- log4j-sniffer
- lpd8editor
- mangayomi
- mangayomi.debug
- mangayomi.pubcache
- multipass
- musicpod
- musicpod.debug
- musicpod.pubcache
- nbqa
- nbqa.dist
- oneanime
- oneanime.debug
- oneanime.pubcache
- onefetch
- pentestgpt
- pentestgpt.dist
- pied
- pied.debug
- pied.pubcache
- pilipalax
- pilipalax.debug
- pilipalax.pubcache
- pinnwand
- pinnwand.dist
- pre-commit
- pre-commit.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.flet-cli
- python312Packages.flet-cli.dist
- python312Packages.flet-desktop
- python312Packages.flet-desktop.dist
- python312Packages.flet-web
- python312Packages.flet-web.dist
- python312Packages.gftools
- python312Packages.gftools.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.notobuilder
- python312Packages.notobuilder.dist
- python312Packages.playwright
- python312Packages.playwright-stealth
- python312Packages.playwright-stealth.dist
- python312Packages.playwright.dist
- python312Packages.playwrightcapture
- python312Packages.playwrightcapture.dist
- python312Packages.pre-commit-hooks
- python312Packages.pre-commit-hooks.dist
- python312Packages.pycookiecheat
- python312Packages.pycookiecheat.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python313Packages.commitizen
- python313Packages.commitizen.dist
- python313Packages.flet-cli
- python313Packages.flet-cli.dist
- python313Packages.flet-desktop
- python313Packages.flet-desktop.dist
- python313Packages.flet-web
- python313Packages.flet-web.dist
- python313Packages.font-v
- python313Packages.font-v.dist
- python313Packages.fontbakery
- python313Packages.fontbakery.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.playwright
- python313Packages.playwright-stealth
- python313Packages.playwright-stealth.dist
- python313Packages.playwright.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.pre-commit-hooks
- python313Packages.pre-commit-hooks.dist
- python313Packages.pycookiecheat
- python313Packages.pycookiecheat.dist
- python313Packages.pytest-playwright
- python313Packages.pytest-playwright.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- rustdesk-flutter
- rustdesk-flutter.debug
- rustdesk-flutter.pubcache
- saber
- saber.debug
- saber.pubcache
- shot-scraper
- shot-scraper.dist
- simple-live-app
- simple-live-app.debug
- simple-live-app.pubcache
- sly
- sly.debug
- sly.pubcache
- stellar-core
- taler-challenger
- taler-merchant
- taler-sync
- taler-wallet-core
- theharvester
- theharvester.dist
- urlwatch
- urlwatch.dist
- venera
- venera.debug
- venera.pubcache
- visidata
- visidata.dist
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache
- zcash
- zsh-powerlevel10k
