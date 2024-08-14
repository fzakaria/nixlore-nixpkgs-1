From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.apsw: 3.46.0.1 -> 3.46.1.0
Date: Wed, 14 Aug 2024 06:12:27 +0000
Message-ID: <334484.c2287934880@nixpkgs.nixlore.dev>
In-Reply-To: <334484@nixpkgs.nixlore.dev>
References: <334484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334484#issuecomment-2287934880
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 334484` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

19 packages marked as broken and skipped:

- aw-watcher-afk
- aw-watcher-afk.dist
- calibre
- etesync-dav
- etesync-dav.dist
- frigate
- khoj
- khoj.dist
- python311Packages.llama-index-vector-stores-postgres
- python311Packages.llama-index-vector-stores-postgres.dist
- python311Packages.nplusone
- python311Packages.nplusone.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python312Packages.nplusone
- python312Packages.nplusone.dist
- sublime-music
- sublime-music.dist
- unbook

  3 packages failed to build and already failed to build on hydra master:

- aw-qt: plain log <https://termbin.com/xyle>
- aw-watcher-window: plain log <https://termbin.com/og3k>
- dep-scan: plain log <https://termbin.com/tpvu>

  3 packages failed to build and are new build failures:

- aw-qt.dist: plain log <https://termbin.com/ipw5>
- aw-watcher-window.dist: plain log <https://termbin.com/xin8>
- dep-scan.dist: plain log <https://termbin.com/9sf5>

79 packages built:

- matrix-commander
- matrix-commander.dist
- open-webui
- open-webui.dist
- opsdroid
- opsdroid.dist
- pantalaimon
- pantalaimon-headless
- pantalaimon-headless.dist
- pantalaimon.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- python311Packages.appthreat-vulnerability-db
- python311Packages.appthreat-vulnerability-db.dist
- python311Packages.apsw
- python311Packages.apsw.dist
- python311Packages.aw-client
- python311Packages.aw-client.dist
- python311Packages.aw-core
- python311Packages.aw-core.dist
- python311Packages.etesync
- python311Packages.etesync.dist
- python311Packages.flask-admin
- python311Packages.flask-admin.dist
- python311Packages.flask-security-too
- python311Packages.flask-security-too.dist
- python311Packages.matrix-nio
- python311Packages.matrix-nio.dist
- python311Packages.peewee
- python311Packages.peewee-migrate
- python311Packages.peewee-migrate.dist
- python311Packages.peewee.dist
- python311Packages.pgvector
- python311Packages.pgvector.dist
- python311Packages.wtf-peewee
- python311Packages.wtf-peewee.dist
- python311Packages.yfinance
- python311Packages.yfinance.dist
- python311Packages.zulip
- python311Packages.zulip.dist
- python312Packages.appthreat-vulnerability-db
- python312Packages.appthreat-vulnerability-db.dist
- python312Packages.apsw
- python312Packages.apsw.dist
- python312Packages.aw-client
- python312Packages.aw-client.dist
- python312Packages.aw-core
- python312Packages.aw-core.dist
- python312Packages.etesync
- python312Packages.etesync.dist
- python312Packages.flask-admin
- python312Packages.flask-admin.dist
- python312Packages.flask-security-too
- python312Packages.flask-security-too.dist
- python312Packages.matrix-nio
- python312Packages.matrix-nio.dist
- python312Packages.peewee
- python312Packages.peewee-migrate
- python312Packages.peewee-migrate.dist
- python312Packages.peewee.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python312Packages.wtf-peewee
- python312Packages.wtf-peewee.dist
- python312Packages.yfinance
- python312Packages.yfinance.dist
- python312Packages.zulip
- python312Packages.zulip.dist
- semgrep
- semgrep.dist
- sqlite-web
- sqlite-web.dist
- visidata
- visidata.dist
- weechatScripts.weechat-matrix
- zulip-term
- zulip-term.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

opsdroid:

got build log for '/nix/store/fqqvfxn23c0qhwbgxz26rlqklfi05jga-python3.12-opsdroid-0.30.0' from 'daemon'
When evaluating attribute ‘opsdroid’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/applications/networking/opsdroid/default.nix:70:
```
   |
70 |     description = "Open source chat-ops bot framework";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.etesync.dist:

got build log for '/nix/store/i945dpd2py2bny4ih1xxxrvz4jsgbyfm-python3.11-etesync-0.12.1-dist' from 'daemon'
When evaluating attribute ‘python311Packages.etesync.dist’:
warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/etesync/default.nix:71:5:
```
   |
71 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python311Packages.etesync:

got build log for '/nix/store/53vk4d225qm70jlwmzanvyyrh90brgbf-python3.11-etesync-0.12.1' from 'daemon'
When evaluating attribute ‘python311Packages.etesync’:
warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/etesync/default.nix:71:5:
```
   |
71 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python311Packages.peewee.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/r12ajbb4jhq6shbby72jd950xlgpk7ak-python3.11-peewee-3.17.6-dist' from 'daemon'
When evaluating attribute ‘python311Packages.peewee.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/peewee/default.nix:59:5:
```
   |
59 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.peewee:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/90fhxa7b7ssfki5dvcyqrcqfnmszr3hh-python3.11-peewee-3.17.6' from 'daemon'
When evaluating attribute ‘python311Packages.peewee’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/peewee/default.nix:59:5:
```
   |
59 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.wtf-peewee.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/s07l3fhx9c967589kxw1skq16dngrg01-python3.11-wtf-peewee-3.0.5-dist' from 'daemon'
When evaluating attribute ‘python311Packages.wtf-peewee.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/wtf-peewee/default.nix:38:5:
```
   |
38 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.wtf-peewee:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/isb20fxfkx3s80dss1a9iinjlmf0ps62-python3.11-wtf-peewee-3.0.5' from 'daemon'
When evaluating attribute ‘python311Packages.wtf-peewee’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/wtf-peewee/default.nix:38:5:
```
   |
38 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.etesync.dist:

got build log for '/nix/store/mi5wnfbgqz4i7frd8q562z0w8v9zbmw5-python3.12-etesync-0.12.1-dist' from 'daemon'
When evaluating attribute ‘python312Packages.etesync.dist’:
warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/etesync/default.nix:71:5:
```
   |
71 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python312Packages.etesync:

got build log for '/nix/store/pyzf3f9c7hfw8m40f7wawj1ia7zzczva-python3.12-etesync-0.12.1' from 'daemon'
When evaluating attribute ‘python312Packages.etesync’:
warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/etesync/default.nix:71:5:
```
   |
71 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python312Packages.peewee.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/6ciz7c49ghk4d87q3abg7i8ahcxhrgc4-python3.12-peewee-3.17.6-dist' from 'daemon'
When evaluating attribute ‘python312Packages.peewee.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/peewee/default.nix:59:5:
```
   |
59 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.peewee:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/29f46wy44dmwrrmn4h53qpndzkamn64y-python3.12-peewee-3.17.6' from 'daemon'
When evaluating attribute ‘python312Packages.peewee’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/peewee/default.nix:59:5:
```
   |
59 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.wtf-peewee.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/rgnh17mchxfiwskxi828czhafn7a9paf-python3.12-wtf-peewee-3.0.5-dist' from 'daemon'
When evaluating attribute ‘python312Packages.wtf-peewee.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/wtf-peewee/default.nix:38:5:
```
   |
38 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.wtf-peewee:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/b593520l72zwbxkfdwm4k6hq2fziqb4s-python3.12-wtf-peewee-3.0.5' from 'daemon'
When evaluating attribute ‘python312Packages.wtf-peewee’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/wtf-peewee/default.nix:38:5:
```
   |
38 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

weechatScripts.weechat-matrix:

got build log for '/nix/store/d83n1gy69sj93w5b2p0i50a688x0b7hp-python3.12-weechat-matrix-0.3.0' from 'daemon'
When evaluating attribute ‘weechatScripts.weechat-matrix’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix:98:
```
   |
98 |     description = "Python plugin for Weechat that lets Weechat communicate over the Matrix protocol";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
