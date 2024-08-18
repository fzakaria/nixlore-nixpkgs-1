From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apsw: fix build on Darwin
Date: Sun, 18 Aug 2024 11:10:50 +0000
Message-ID: <335462.c2295222527@nixpkgs.nixlore.dev>
In-Reply-To: <335462@nixpkgs.nixlore.dev>
References: <335462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335462#issuecomment-2295222527
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 335462` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

40 packages marked as broken and skipped:

- aw-watcher-afk
- aw-watcher-afk.dist
- calibre
- etesync-dav
- etesync-dav.dist
- frigate
- khoj
- khoj.dist
- matrix-commander
- matrix-commander.dist
- opsdroid
- opsdroid.dist
- pantalaimon
- pantalaimon-headless
- pantalaimon-headless.dist
- pantalaimon.dist
- python311Packages.llama-index-vector-stores-postgres
- python311Packages.llama-index-vector-stores-postgres.dist
- python311Packages.matrix-nio
- python311Packages.matrix-nio.dist
- python311Packages.nplusone
- python311Packages.nplusone.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python311Packages.zulip
- python311Packages.zulip.dist
- python312Packages.matrix-nio
- python312Packages.matrix-nio.dist
- python312Packages.nplusone
- python312Packages.nplusone.dist
- python312Packages.zulip
- python312Packages.zulip.dist
- sublime-music
- sublime-music.dist
- unbook
- visidata
- visidata.dist
- weechatScripts.weechat-matrix
- zulip-term
- zulip-term.dist

  4 packages failed to build and already failed to build on hydra master:

- aw-qt: plain log <https://termbin.com/19ep>
- aw-watcher-window: plain log <https://termbin.com/gw0x>
- dep-scan: plain log <https://termbin.com/g6qq>
- python312Packages.pgvector: plain log <https://termbin.com/ibzp>

  4 packages failed to build and are new build failures:

- aw-qt.dist: plain log <https://termbin.com/4i7h>
- aw-watcher-window.dist: plain log <https://termbin.com/kg8c>
- dep-scan.dist: plain log <https://termbin.com/1n0h>
- python312Packages.pgvector.dist: plain log <https://termbin.com/v4ga>

56 packages built:

- open-webui
- open-webui.dist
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
- python312Packages.peewee
- python312Packages.peewee-migrate
- python312Packages.peewee-migrate.dist
- python312Packages.peewee.dist
- python312Packages.wtf-peewee
- python312Packages.wtf-peewee.dist
- python312Packages.yfinance
- python312Packages.yfinance.dist
- semgrep
- semgrep.dist
- sqlite-web
- sqlite-web.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python311Packages.etesync.dist:

got build log for '/nix/store/wkvabbyms02zhy334q28iyankxhvm6xd-python3.11-etesync-0.12.1-dist' from 'daemon'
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

got build log for '/nix/store/c169wa6qb8anzpxrnlwn8g25k56ij3gd-python3.11-etesync-0.12.1' from 'daemon'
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

got build log for '/nix/store/cp0n9ad3ymj4prpyj3q48bm2vyg2frpm-python3.11-peewee-3.17.6-dist' from 'daemon'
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

got build log for '/nix/store/bd45xv3xab4hspk3jpprszll5366apqq-python3.11-peewee-3.17.6' from 'daemon'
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

got build log for '/nix/store/kv6vlr844kjm38sz6lfksjj0gsibj56i-python3.11-wtf-peewee-3.0.5-dist' from 'daemon'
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

got build log for '/nix/store/343dilflyxg4km4bkr63pz8x0wc1fy6q-python3.11-wtf-peewee-3.0.5' from 'daemon'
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

got build log for '/nix/store/33pp557y4jn1fmigqags789b20xrrgda-python3.12-etesync-0.12.1-dist' from 'daemon'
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

got build log for '/nix/store/4303wkyn4yghn8xpwly3jalriksi4bg0-python3.12-etesync-0.12.1' from 'daemon'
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

got build log for '/nix/store/bd41hq3vnfglh88n9v2lhq996yvr4bvk-python3.12-peewee-3.17.6-dist' from 'daemon'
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

got build log for '/nix/store/hn9c1fncndxk1hhq4rdwxw82rvvpj2aj-python3.12-peewee-3.17.6' from 'daemon'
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

got build log for '/nix/store/0d5mc6d9qgc2qvda8pjziycaiw4d684z-python3.12-wtf-peewee-3.0.5-dist' from 'daemon'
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

got build log for '/nix/store/sqn0p00limkv47jja03xcx3dj2yh7kwq-python3.12-wtf-peewee-3.0.5' from 'daemon'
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
