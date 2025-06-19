From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] treewide: use pytest-cov-stub
Date: Thu, 19 Jun 2025 23:06:15 +0000
Message-ID: <417430.c2989335106@nixpkgs.nixlore.dev>
In-Reply-To: <417430@nixpkgs.nixlore.dev>
References: <417430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417430#issuecomment-2989335106
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417430`

---
### `x86_64-linux`

  :fast_forward: 14 packages marked as broken and skipped:

- canaille
- canaille.dist
- cloudsmith-cli
- cloudsmith-cli.dist
- executor
- executor.dist
- python312Packages.pyramid-beaker
- python312Packages.pyramid-beaker.dist
- python313Packages.pyramid-beaker
- python313Packages.pyramid-beaker.dist
- rotate-backups
- rotate-backups.dist
- update-dotdee
- update-dotdee.dist

  :x: 29 packages failed to build:

- python312Packages.aiohttp-apispec
- python312Packages.aiohttp-apispec.dist
- python312Packages.colcon-mixin
- python312Packages.colcon-mixin.dist
- python312Packages.colcon-ros-domain-id-coordinator
- python312Packages.colcon-ros-domain-id-coordinator.dist
- python312Packages.devpi-ldap
- python312Packages.devpi-ldap.dist
- python312Packages.pyipv8
- python312Packages.pyipv8.dist
- python312Packages.slack-bolt
- python312Packages.slack-bolt.dist
- python312Packages.webargs
- python312Packages.webargs.dist
- python313Packages.aiohttp-apispec
- python313Packages.aiohttp-apispec.dist
- python313Packages.colcon-mixin
- python313Packages.colcon-mixin.dist
- python313Packages.colcon-ros-domain-id-coordinator
- python313Packages.colcon-ros-domain-id-coordinator.dist
- python313Packages.pyipv8
- python313Packages.pyipv8.dist
- python313Packages.slack-bolt
- python313Packages.slack-bolt.dist
- python313Packages.webargs
- python313Packages.webargs.dist
- tribler
- zulip-term
- zulip-term.dist

  :white_check_mark: 172 packages built:

- beets (beetsPackages.beets, beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man)
- beetsPackages.alternatives
- beetsPackages.alternatives.dist
- beetsPackages.audible
- beetsPackages.audible.dist
- beetsPackages.beets-minimal
- beetsPackages.beets-minimal.dist
- beetsPackages.beets-minimal.doc
- beetsPackages.beets-minimal.man
- beetsPackages.copyartifacts
- beetsPackages.copyartifacts.dist
- beetsPackages.filetote
- beetsPackages.filetote.dist
- bepasty
- bepasty.dist
- buildbot (buildbotPackages.buildbot)
- buildbot-full (buildbotPackages.buildbot-full)
- buildbot-ui (buildbotPackages.buildbot-ui)
- buildbot.dist (buildbotPackages.buildbot.dist)
- buku
- buku.dist
- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- fastcov
- fastcov.dist
- fittrackee
- fittrackee.dist
- git-pw
- git-pw.dist
- isso
- isso.dist
- isso.doc
- solaar.udev (logitech-udev-rules)
- memray
- memray.dist
- patroni
- patroni.dist
- python312Packages.cornice
- python312Packages.cornice.dist
- python312Packages.cypherpunkpay
- python312Packages.cypherpunkpay.dist
- python312Packages.deform
- python312Packages.deform.dist
- python312Packages.deltalake
- python312Packages.deltalake.dist
- python312Packages.dramatiq-abort
- python312Packages.dramatiq-abort.dist
- python312Packages.executor
- python312Packages.executor.dist
- python312Packages.imbalanced-learn
- python312Packages.imbalanced-learn.dist
- python312Packages.langchain-perplexity
- python312Packages.langchain-perplexity.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python312Packages.nonbloat-db
- python312Packages.nonbloat-db.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.plaster
- python312Packages.plaster-pastedeploy
- python312Packages.plaster-pastedeploy.dist
- python312Packages.plaster.dist
- python312Packages.property-manager
- python312Packages.property-manager.dist
- python312Packages.pygerber
- python312Packages.pygerber.dist
- python312Packages.pypugjs
- python312Packages.pypugjs.dist
- python312Packages.pyramid
- python312Packages.pyramid-chameleon
- python312Packages.pyramid-chameleon.dist
- python312Packages.pyramid-exclog
- python312Packages.pyramid-exclog.dist
- python312Packages.pyramid-jinja2
- python312Packages.pyramid-jinja2.dist
- python312Packages.pyramid-mako
- python312Packages.pyramid-mako.dist
- python312Packages.pyramid-multiauth
- python312Packages.pyramid-multiauth.dist
- python312Packages.pyramid.dist
- python312Packages.reikna
- python312Packages.reikna.dist
- python312Packages.sanic-ext
- python312Packages.sanic-ext.dist
- python312Packages.sklearn-compat
- python312Packages.sklearn-compat.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.update-dotdee
- python312Packages.update-dotdee.dist
- python313Packages.cornice
- python313Packages.cornice.dist
- python313Packages.cypherpunkpay
- python313Packages.cypherpunkpay.dist
- python313Packages.deform
- python313Packages.deform.dist
- python313Packages.deltalake
- python313Packages.deltalake.dist
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist
- python313Packages.dramatiq-abort
- python313Packages.dramatiq-abort.dist
- python313Packages.imbalanced-learn
- python313Packages.imbalanced-learn.dist
- python313Packages.langchain-perplexity
- python313Packages.langchain-perplexity.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.nonbloat-db
- python313Packages.nonbloat-db.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.plaster
- python313Packages.plaster-pastedeploy
- python313Packages.plaster-pastedeploy.dist
- python313Packages.plaster.dist
- python313Packages.property-manager
- python313Packages.property-manager.dist
- python313Packages.pygerber
- python313Packages.pygerber.dist
- python313Packages.pypugjs
- python313Packages.pypugjs.dist
- python313Packages.pyramid
- python313Packages.pyramid-chameleon
- python313Packages.pyramid-chameleon.dist
- python313Packages.pyramid-exclog
- python313Packages.pyramid-exclog.dist
- python313Packages.pyramid-jinja2
- python313Packages.pyramid-jinja2.dist
- python313Packages.pyramid-mako
- python313Packages.pyramid-mako.dist
- python313Packages.pyramid-multiauth
- python313Packages.pyramid-multiauth.dist
- python313Packages.pyramid.dist
- python313Packages.reikna
- python313Packages.reikna.dist
- python313Packages.sanic-ext
- python313Packages.sanic-ext.dist
- python313Packages.sklearn-compat
- python313Packages.sklearn-compat.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- rexi
- rexi.dist
- sbomnix
- sbomnix.dist
- solaar
- solaar.dist
- supergee
- tocpdf
- tocpdf.dist
- unstructured-api
- vim-vint
- vim-vint.dist
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
