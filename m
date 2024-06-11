From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.apsw: 3.45.3.0 -> 3.46.0.0
Date: Tue, 11 Jun 2024 12:32:45 +0000
Message-ID: <314138.c2160646389@nixpkgs.nixlore.dev>
In-Reply-To: <314138@nixpkgs.nixlore.dev>
References: <314138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314138#issuecomment-2160646389
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 314138` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

10 packages marked as broken and skipped:

- khoj
- khoj.dist
- python311Packages.nplusone
- python311Packages.nplusone.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.nplusone
- python312Packages.nplusone.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  1 package failed to build and already failed to build on hydra master:

- sublime-music: plain log <https://termbin.com/6jqu>

  1 package failed to build and are new build failure:

- sublime-music.dist: plain log <https://termbin.com/wnwi>

97 packages built:

- activitywatch
- aw-qt
- aw-qt.dist
- aw-watcher-afk
- aw-watcher-afk.dist
- aw-watcher-window
- aw-watcher-window.dist
- calibre
- cozy
- etesync-dav
- etesync-dav.dist
- frigate
- gkraken
- gwe
- home-assistant-component-tests.matrix
- matrix-commander
- matrix-commander.dist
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
- private-gpt
- private-gpt.dist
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
- python311Packages.llama-index-vector-stores-postgres
- python311Packages.llama-index-vector-stores-postgres.dist
- python311Packages.matrix-nio
- python311Packages.matrix-nio.dist
- python311Packages.peewee
- python311Packages.peewee-migrate
- python311Packages.peewee-migrate.dist
- python311Packages.peewee.dist
- python311Packages.pgvector
- python311Packages.pgvector.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python311Packages.wtf-peewee
- python311Packages.wtf-peewee.dist
- python311Packages.yfinance
- python311Packages.yfinance.dist
- python311Packages.zulip
- python311Packages.zulip.dist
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
- s3ql
- s3ql.dist
- semgrep
- semgrep.dist
- sqlite-web
- sqlite-web.dist
- unbook
- visidata
- visidata.dist
- vorta
- vorta.dist
- weechatScripts.weechat-matrix
- zulip-term
- zulip-term.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

activitywatch:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

An empty (vendor) directory got detected.

If this is a go package try replacing vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
with vendorSha256 = null;

got build log for '/nix/store/x0jgmvswr4xgwyfhq8hg70dn8d9jd63j-activitywatch-0.12.2' from 'daemon'
When evaluating attribute ‘activitywatch’:
warning: unused-argument
Unused argument: `paths`.
Near pkgs/build-support/trivial-builders/default.nix:469:7:
```
    |
469 |     , paths
    |       ^
```
opsdroid:

got build log for '/nix/store/mjn5hjjlqhsy50hf5z07r2rvxzc6kshg-python3.11-opsdroid-0.25.0' from 'daemon'
When evaluating attribute ‘opsdroid’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/applications/networking/opsdroid/default.nix:30:
```
   |
30 |     description = "Open source chat-ops bot framework";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.etesync.dist:

got build log for '/nix/store/0qpf13zlc81y5chjrnwqqiskkscwr5x6-python3.11-etesync-0.12.1-dist' from 'daemon'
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

got build log for '/nix/store/faqzm3r4kjw0254q851dv93za2yah9m3-python3.11-etesync-0.12.1' from 'daemon'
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

got build log for '/nix/store/8bb03b4sc43gniqkma70gmg5yh1j35qv-python3.11-peewee-3.17.5-dist' from 'daemon'
When evaluating attribute ‘python311Packages.peewee.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/peewee/default.nix:59:5:
```
   |
59 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.peewee:

got build log for '/nix/store/isx25fjh6q5w5v0l6kvx0dlmmj3aw619-python3.11-peewee-3.17.5' from 'daemon'
When evaluating attribute ‘python311Packages.peewee’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/peewee/default.nix:59:5:
```
   |
59 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.wtf-peewee.dist:

got build log for '/nix/store/q7vkcyq0m5x1l0jccxpfp8aqbw83y227-python3.11-wtf-peewee-3.0.5-dist' from 'daemon'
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

got build log for '/nix/store/0341hc03drh6k8wm35qiqm9n587jz5ss-python3.11-wtf-peewee-3.0.5' from 'daemon'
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

python311Packages.zulip.dist:

got build log for '/nix/store/9j6khi3156yi0js19g1waf9zc3cphhc7-python3.11-zulip-0.9.0-dist' from 'daemon'
When evaluating attribute ‘python311Packages.zulip.dist’:
warning: unused-argument
Unused argument: `matrix-client`.
Near pkgs/development/python-modules/zulip/default.nix:8:3:
```
  |
8 |   matrix-client,
  |   ^
```
python311Packages.zulip:

got build log for '/nix/store/nj2i1i0932q69lzymgx9q3b4475wp1fr-python3.11-zulip-0.9.0' from 'daemon'
When evaluating attribute ‘python311Packages.zulip’:
warning: unused-argument
Unused argument: `matrix-client`.
Near pkgs/development/python-modules/zulip/default.nix:8:3:
```
  |
8 |   matrix-client,
  |   ^
```
python312Packages.etesync.dist:

got build log for '/nix/store/53nkm80xs4pzgzxk3fnlasfzpz9x175k-python3.12-etesync-0.12.1-dist' from 'daemon'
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

got build log for '/nix/store/6vkk0i9k982wdaym8a612srwrmp7d1gb-python3.12-etesync-0.12.1' from 'daemon'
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

got build log for '/nix/store/9s89fz7klw3cxzfvx97bisa5ql1fjlr4-python3.12-peewee-3.17.5-dist' from 'daemon'
When evaluating attribute ‘python312Packages.peewee.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/peewee/default.nix:59:5:
```
   |
59 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.peewee:

got build log for '/nix/store/wsy7bc1bdwk3m3vz79m2mw44p835g6l6-python3.12-peewee-3.17.5' from 'daemon'
When evaluating attribute ‘python312Packages.peewee’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/peewee/default.nix:59:5:
```
   |
59 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.wtf-peewee.dist:

got build log for '/nix/store/fwjc4p44q0ac061p63dvsj9x6mv0pqhd-python3.12-wtf-peewee-3.0.5-dist' from 'daemon'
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

got build log for '/nix/store/2nfazs6m8h62lg0v8bkk0ylgmh8y10pg-python3.12-wtf-peewee-3.0.5' from 'daemon'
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

python312Packages.zulip.dist:

got build log for '/nix/store/nys26fciby42ihjyamcm7f28l06f4k3f-python3.12-zulip-0.9.0-dist' from 'daemon'
When evaluating attribute ‘python312Packages.zulip.dist’:
warning: unused-argument
Unused argument: `matrix-client`.
Near pkgs/development/python-modules/zulip/default.nix:8:3:
```
  |
8 |   matrix-client,
  |   ^
```
python312Packages.zulip:

got build log for '/nix/store/05g8a41askgyvxqyk2rcx92r130q1pik-python3.12-zulip-0.9.0' from 'daemon'
When evaluating attribute ‘python312Packages.zulip’:
warning: unused-argument
Unused argument: `matrix-client`.
Near pkgs/development/python-modules/zulip/default.nix:8:3:
```
  |
8 |   matrix-client,
  |   ^
```
sublime-music.dist:

error: build log of '/nix/store/nirmq6211lyrgfka9jlxijjfl6fh541v-sublime-music-0.12.0-dist' is not available
When evaluating attribute ‘sublime-music.dist’:
warning: unused-argument
Unused argument: `chromecastSupport`.
Near pkgs/applications/audio/sublime-music/default.nix:8:3:
```
  |
8 | , chromecastSupport ? false
  |   ^
```
warning: unused-argument
Unused argument: `serverSupport`.
Near pkgs/applications/audio/sublime-music/default.nix:9:3:
```
  |
9 | , serverSupport ? false
  |   ^
```
sublime-music:

error: build log of '/nix/store/37v7n58v1vr4i6d7xsf4iymdks0hc4jv-sublime-music-0.12.0' is not available
When evaluating attribute ‘sublime-music’:
warning: unused-argument
Unused argument: `chromecastSupport`.
Near pkgs/applications/audio/sublime-music/default.nix:8:3:
```
  |
8 | , chromecastSupport ? false
  |   ^
```
warning: unused-argument
Unused argument: `serverSupport`.
Near pkgs/applications/audio/sublime-music/default.nix:9:3:
```
  |
9 | , serverSupport ? false
  |   ^
```
unbook:

got build log for '/nix/store/dlzsksgsinzmzs6k6vyr5k4sr70yhdmq-unbook-0.8.2' from 'daemon'
When evaluating attribute ‘unbook’:
warning: environment-variables-go-to-env
Environment variable `PKG_CONFIG_ALLOW_CROSS` should be moved to `env` attribute rather than being passed directly to ‘stdenv.mkDerivation’.

Near pkgs/build-support/rust/build-rust-package/default.nix:135:3:
```
    |
135 |   PKG_CONFIG_ALLOW_CROSS =
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/environment-variables-go-to-env.md

weechatScripts.weechat-matrix:

got build log for '/nix/store/2d3idal65nm0gfccnn0a7y6i6v32gcvs-python3.11-weechat-matrix-0.3.0' from 'daemon'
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
