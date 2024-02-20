From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.unidecode: 1.3.6 -> 1.3.8
Date: Tue, 20 Feb 2024 10:56:48 +0000
Message-ID: <288758.c1953960510@nixpkgs.nixlore.dev>
In-Reply-To: <288758@nixpkgs.nixlore.dev>
References: <288758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288758#issuecomment-1953960510
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 288758` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages marked as broken and skipped:

- ha-mqtt-discoverable-cli
- ha-mqtt-discoverable-cli.dist
- python311Packages.ha-mqtt-discoverable
- python311Packages.ha-mqtt-discoverable.dist
- python311Packages.scikit-optimize
- python311Packages.scikit-optimize.dist
- python312Packages.abjad
- python312Packages.abjad.dist
- python312Packages.ha-mqtt-discoverable
- python312Packages.ha-mqtt-discoverable.dist
- python312Packages.napari-npe2
- python312Packages.napari-npe2.dist
- python312Packages.pelican
- python312Packages.pelican.dist
- python312Packages.pytomlpp
- python312Packages.pytomlpp.dist
- python312Packages.sphinx-material
- python312Packages.sphinx-material.dist
- python312Packages.uqbar
- python312Packages.uqbar.dist

  16 packages failed to build:

- napari (python311Packages.napari)
- napari.dist (python311Packages.napari.dist)
- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist
- passExtensions.pass-audit
- passExtensions.pass-audit.man
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python312Packages.bcg
- python312Packages.bcg.dist
- python312Packages.green
- python312Packages.green.dist
- swaglyrics
- swaglyrics.dist

  129 packages built:

- beets (beetsPackages.beets ,beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist ,beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc ,beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man ,beetsPackages.beets.man)
- beetsPackages.alternatives
- beetsPackages.alternatives.dist
- beetsPackages.beets-minimal
- beetsPackages.beets-minimal.dist
- beetsPackages.beets-minimal.doc
- beetsPackages.beets-minimal.man
- beetsPackages.copyartifacts
- beetsPackages.copyartifacts.dist
- beetsPackages.extrafiles
- beetsPackages.extrafiles.dist
- calibre-web
- calibre-web.dist
- easyocr (python311Packages.easyocr)
- easyocr.dist (python311Packages.easyocr.dist)
- frigate
- grapejuice
- grapejuice.dist
- hypnotix
- jacktrip
- keepkey-agent (python311Packages.keepkey-agent)
- keepkey-agent.dist (python311Packages.keepkey-agent.dist)
- khard
- khard.dist
- kmymoney
- komikku
- lbdb
- ledger-agent (python311Packages.ledger-agent)
- ledger-agent.dist (python311Packages.ledger-agent.dist)
- markdown-anki-decks
- markdown-anki-decks.dist
- monophony
- mopidy-jellyfin
- mopidy-jellyfin.dist
- octoprint
- octoprint.dist
- onlykey-agent
- onlykey-agent.dist
- opensnitch-ui
- opensnitch-ui.dist
- passExtensions.pass-import
- passExtensions.pass-import.dist
- pleroma-bot
- pleroma-bot.dist
- python311Packages.abjad
- python311Packages.abjad.dist
- python311Packages.atomman
- python311Packages.atomman.dist
- python311Packages.awesome-slugify
- python311Packages.awesome-slugify.dist
- python311Packages.bcf
- python311Packages.bcf.dist
- python311Packages.bcg
- python311Packages.bcg.dist
- python311Packages.bch
- python311Packages.bch.dist
- python311Packages.green
- python311Packages.green.dist
- python311Packages.libagent
- python311Packages.libagent.dist
- python311Packages.mpris-server
- python311Packages.mpris-server.dist
- python311Packages.mqtt2influxdb
- python311Packages.mqtt2influxdb.dist
- python311Packages.napari-npe2
- python311Packages.napari-npe2.dist
- python311Packages.nikola
- python311Packages.nikola.dist
- python311Packages.pelican
- python311Packages.pelican.dist
- python311Packages.potentials
- python311Packages.potentials.dist
- python311Packages.preggy
- python311Packages.preggy.dist
- python311Packages.pyaml
- python311Packages.pyaml.dist
- python311Packages.python-frontmatter
- python311Packages.python-frontmatter.dist
- python311Packages.pytomlpp
- python311Packages.pytomlpp.dist
- python311Packages.sphinx-material
- python311Packages.sphinx-material.dist
- python311Packages.thelogrus
- python311Packages.thelogrus.dist
- trezor-agent (python311Packages.trezor-agent)
- trezor-agent.dist (python311Packages.trezor-agent.dist)
- python311Packages.unicode-slugify
- python311Packages.unicode-slugify.dist
- python311Packages.unidecode
- python311Packages.unidecode.dist
- python311Packages.uqbar
- python311Packages.uqbar.dist
- python311Packages.weboob
- python311Packages.weboob.dist
- python311Packages.woob
- python311Packages.woob.dist
- python312Packages.awesome-slugify
- python312Packages.awesome-slugify.dist
- python312Packages.bcf
- python312Packages.bcf.dist
- python312Packages.bch
- python312Packages.bch.dist
- python312Packages.mpris-server
- python312Packages.mpris-server.dist
- python312Packages.pyaml
- python312Packages.pyaml.dist
- python312Packages.python-frontmatter
- python312Packages.python-frontmatter.dist
- python312Packages.thelogrus
- python312Packages.thelogrus.dist
- python312Packages.unidecode
- python312Packages.unidecode.dist
- sacad
- sacad.dist
- searxng
- searxng.dist
- spotdl
- spotdl.dist
- sqlite3-to-mysql
- sqlite3-to-mysql.dist
- ytmdl
- ytmdl.dist
