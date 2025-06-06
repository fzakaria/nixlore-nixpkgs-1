From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] treewide: migrate to pytest-cov-stub
Date: Fri, 06 Jun 2025 03:41:11 +0000
Message-ID: <413119.c2947981528@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119#issuecomment-2947981528
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413119 --package python313Packages.rokuecp --package python313Packages.httpx-ws --package python313Packages.flufl-i18n --package python313Packages.httplib2 --package python313Packages.jsonschema-spec --package python313Packages.dbus-next --package python313Packages.duecredit --package python313Packages.portalocker --package python313Packages.lmfit --package python313Packages.tailscale --package python313Packages.h5io --package python313Packages.pyxnat --package python313Packages.usb-devices --package python313Packages.pastedeploy --package python313Packages.fpdf2 --package python313Packages.pyecoforest --package python313Packages.ipfshttpclient --package python313Packages.pot --package python313Packages.p1monitor --package python313Packages.dramatiq --package python313Packages.respx --package python313Packages.discovery30303 --package python313Packages.pymemcache --package python313Packages.aws-secretsmanager-caching --package python313Packages.scikit-rf --package python313Packages.openapi-spec-validator --package python313Packages.python-stdnum --package python313Packages.unifi-discovery --package python313Packages.tablib --package papis --package python313Packages.django-markup --package python313Packages.demesdraw --package python313Packages.measurement --package python313Packages.polyline --package python313Packages.python-escpos --package python313Packages.clldutils --package python313Packages.openapi-schema-validator --package python313Packages.texsoup --package latex2mathml --package luddite --package python313Packages.semver --package python313Packages.pypinyin --package python313Packages.pydash --package python313Packages.kasa-crypt --package python313Packages.python-matter-server --package python313Packages.motioneye-client --package python313Packages.pathable --package python313Packages.pysnooz --package mcstatus --package python313Packages.segments --package python313Packages.wordcloud --package python313Packages.colorzero --package python313Packages.convertertools --package python313Packages.ratelimit --package python313Packages.diskcache --package python313Packages.git-url-parse --package python313Packages.python-lsp-jsonrpc --package python313Packages.tsfresh --package python313Packages.configupdater --package python313Packages.freenub --package python313Packages.sure --package python313Packages.csvw --package python313Packages.simple-rest-client --package python313Packages.kiss-headers --package python313Packages.flit-gettext --package python313Packages.omnikinverter --package python313Packages.tld --package python313Packages.demes --package python313Packages.pythonfinder --package python313Packages.pyzerproc --package python313Packages.sockio --package python313Packages.mt-940 --package python313Packages.kotsu --package python313Packages.langchain-aws --package python313Packages.energyzero --package python313Packages.python-barcode --package python313Packages.pyipp --package python313Packages.warlock --package python313Packages.plotnine --package python313Packages.pyloadapi --package python313Packages.pyramid-jinja2 --package python313Packages.pilkit --package python313Packages.nplusone --package python313Packages.labelbox --package python313Packages.gpiozero --package python313Packages.python-opensky --package python313Packages.elastic-transport --package python313Packages.nikola --package python313Packages.vdirsyncer --package python313Packages.jproperties --package python313Packages.sensor-state-data --package python313Packages.knocki --package python313Packages.flask-dramatiq --package python313Packages.newick --package python313Packages.gridnet --package python313Packages.lcgit --package python313Packages.shtab --package python313Packages.langchain-openai --package python313Packages.watchdog`
Commit: `22c3246369758390de42b0f9cfbd70ccc05f4def`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.clldutils
- python313Packages.clldutils.dist (python313Packages.clldutils.dist.dist)
- python313Packages.nikola
- python313Packages.nikola.dist (python313Packages.nikola.dist.dist)
- python313Packages.segments
- python313Packages.segments.dist (python313Packages.segments.dist.dist)

  :white_check_mark: 189 packages built:

- latex2mathml
- latex2mathml.dist (latex2mathml.dist.dist)
- luddite
- luddite.dist (luddite.dist.dist)
- mcstatus
- mcstatus.dist (mcstatus.dist.dist)
- papis
- papis.dist (papis.dist.dist)
- python313Packages.aws-secretsmanager-caching
- python313Packages.aws-secretsmanager-caching.dist (python313Packages.aws-secretsmanager-caching.dist.dist)
- python313Packages.colorzero
- python313Packages.colorzero.dist (python313Packages.colorzero.dist.dist)
- python313Packages.configupdater
- python313Packages.configupdater.dist (python313Packages.configupdater.dist.dist)
- python313Packages.convertertools
- python313Packages.convertertools.dist (python313Packages.convertertools.dist.dist)
- python313Packages.csvw
- python313Packages.csvw.dist (python313Packages.csvw.dist.dist)
- python313Packages.dbus-next
- python313Packages.dbus-next.dist (python313Packages.dbus-next.dist.dist)
- python313Packages.demes
- python313Packages.demes.dist (python313Packages.demes.dist.dist)
- python313Packages.demesdraw
- python313Packages.demesdraw.dist (python313Packages.demesdraw.dist.dist)
- python313Packages.discovery30303
- python313Packages.discovery30303.dist (python313Packages.discovery30303.dist.dist)
- python313Packages.diskcache
- python313Packages.diskcache.dist (python313Packages.diskcache.dist.dist)
- python313Packages.django-markup
- python313Packages.django-markup.dist (python313Packages.django-markup.dist.dist)
- python313Packages.dramatiq
- python313Packages.dramatiq.dist (python313Packages.dramatiq.dist.dist)
- python313Packages.duecredit
- python313Packages.duecredit.dist (python313Packages.duecredit.dist.dist)
- python313Packages.elastic-transport
- python313Packages.elastic-transport.dist (python313Packages.elastic-transport.dist.dist)
- python313Packages.energyzero
- python313Packages.energyzero.dist (python313Packages.energyzero.dist.dist)
- python313Packages.flask-dramatiq
- python313Packages.flask-dramatiq.dist (python313Packages.flask-dramatiq.dist.dist)
- python313Packages.flit-gettext
- python313Packages.flit-gettext.dist (python313Packages.flit-gettext.dist.dist)
- python313Packages.flufl-i18n
- python313Packages.flufl-i18n.dist (python313Packages.flufl-i18n.dist.dist)
- python313Packages.fpdf2
- python313Packages.fpdf2.dist (python313Packages.fpdf2.dist.dist)
- python313Packages.freenub
- python313Packages.freenub.dist (python313Packages.freenub.dist.dist)
- python313Packages.git-url-parse
- python313Packages.git-url-parse.dist (python313Packages.git-url-parse.dist.dist)
- python313Packages.gpiozero
- python313Packages.gpiozero.dist (python313Packages.gpiozero.dist.dist, python313Packages.gpiozero.dist.doc)
- python313Packages.gpiozero.doc (python313Packages.gpiozero.doc.dist, python313Packages.gpiozero.doc.doc)
- python313Packages.gridnet
- python313Packages.gridnet.dist (python313Packages.gridnet.dist.dist)
- python313Packages.h5io
- python313Packages.h5io.dist (python313Packages.h5io.dist.dist)
- python313Packages.httplib2
- python313Packages.httplib2.dist (python313Packages.httplib2.dist.dist)
- python313Packages.httpx-ws
- python313Packages.httpx-ws.dist (python313Packages.httpx-ws.dist.dist)
- python313Packages.ipfshttpclient
- python313Packages.ipfshttpclient.dist (python313Packages.ipfshttpclient.dist.dist)
- python313Packages.jproperties
- python313Packages.jproperties.dist (python313Packages.jproperties.dist.dist)
- python313Packages.jsonschema-spec
- python313Packages.jsonschema-spec.dist (python313Packages.jsonschema-spec.dist.dist)
- python313Packages.kasa-crypt
- python313Packages.kasa-crypt.dist (python313Packages.kasa-crypt.dist.dist)
- python313Packages.kiss-headers
- python313Packages.kiss-headers.dist (python313Packages.kiss-headers.dist.dist)
- python313Packages.knocki
- python313Packages.knocki.dist (python313Packages.knocki.dist.dist)
- python313Packages.kotsu
- python313Packages.kotsu.dist (python313Packages.kotsu.dist.dist)
- python313Packages.labelbox
- python313Packages.labelbox.dist (python313Packages.labelbox.dist.dist)
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist (python313Packages.langchain-aws.dist.dist)
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist (python313Packages.langchain-openai.dist.dist)
- python313Packages.lcgit
- python313Packages.lcgit.dist (python313Packages.lcgit.dist.dist)
- python313Packages.lmfit
- python313Packages.lmfit.dist (python313Packages.lmfit.dist.dist)
- python313Packages.measurement
- python313Packages.measurement.dist (python313Packages.measurement.dist.dist)
- python313Packages.motioneye-client
- python313Packages.motioneye-client.dist (python313Packages.motioneye-client.dist.dist)
- python313Packages.mt-940
- python313Packages.mt-940.dist (python313Packages.mt-940.dist.dist)
- python313Packages.newick
- python313Packages.newick.dist (python313Packages.newick.dist.dist)
- python313Packages.omnikinverter
- python313Packages.omnikinverter.dist (python313Packages.omnikinverter.dist.dist)
- python313Packages.openapi-schema-validator
- python313Packages.openapi-schema-validator.dist (python313Packages.openapi-schema-validator.dist.dist)
- python313Packages.openapi-spec-validator
- python313Packages.openapi-spec-validator.dist (python313Packages.openapi-spec-validator.dist.dist)
- python313Packages.p1monitor
- python313Packages.p1monitor.dist (python313Packages.p1monitor.dist.dist)
- python313Packages.pastedeploy
- python313Packages.pastedeploy.dist (python313Packages.pastedeploy.dist.dist)
- python313Packages.pathable
- python313Packages.pathable.dist (python313Packages.pathable.dist.dist)
- python313Packages.pilkit
- python313Packages.pilkit.dist (python313Packages.pilkit.dist.dist)
- python313Packages.plotnine
- python313Packages.plotnine.dist (python313Packages.plotnine.dist.dist)
- python313Packages.polyline
- python313Packages.polyline.dist (python313Packages.polyline.dist.dist)
- python313Packages.portalocker
- python313Packages.portalocker.dist (python313Packages.portalocker.dist.dist)
- python313Packages.pot
- python313Packages.pot.dist (python313Packages.pot.dist.dist)
- python313Packages.pydash
- python313Packages.pydash.dist (python313Packages.pydash.dist.dist)
- python313Packages.pyecoforest
- python313Packages.pyecoforest.dist (python313Packages.pyecoforest.dist.dist)
- python313Packages.pyipp
- python313Packages.pyipp.dist (python313Packages.pyipp.dist.dist)
- python313Packages.pyloadapi
- python313Packages.pyloadapi.dist (python313Packages.pyloadapi.dist.dist)
- python313Packages.pymemcache
- python313Packages.pymemcache.dist (python313Packages.pymemcache.dist.dist)
- python313Packages.pypinyin
- python313Packages.pypinyin.dist (python313Packages.pypinyin.dist.dist)
- python313Packages.pyramid-jinja2
- python313Packages.pyramid-jinja2.dist (python313Packages.pyramid-jinja2.dist.dist)
- python313Packages.pysnooz
- python313Packages.pysnooz.dist (python313Packages.pysnooz.dist.dist)
- python313Packages.python-barcode
- python313Packages.python-barcode.dist (python313Packages.python-barcode.dist.dist)
- python313Packages.python-escpos
- python313Packages.python-escpos.dist (python313Packages.python-escpos.dist.dist)
- python313Packages.python-lsp-jsonrpc
- python313Packages.python-lsp-jsonrpc.dist (python313Packages.python-lsp-jsonrpc.dist.dist)
- python313Packages.python-matter-server
- python313Packages.python-matter-server.dist (python313Packages.python-matter-server.dist.dist)
- python313Packages.python-opensky
- python313Packages.python-opensky.dist (python313Packages.python-opensky.dist.dist)
- python313Packages.python-stdnum
- python313Packages.python-stdnum.dist (python313Packages.python-stdnum.dist.dist)
- python313Packages.pythonfinder
- python313Packages.pythonfinder.dist (python313Packages.pythonfinder.dist.dist)
- python313Packages.pyxnat
- python313Packages.pyxnat.dist (python313Packages.pyxnat.dist.dist)
- python313Packages.pyzerproc
- python313Packages.pyzerproc.dist (python313Packages.pyzerproc.dist.dist)
- python313Packages.ratelimit
- python313Packages.ratelimit.dist (python313Packages.ratelimit.dist.dist)
- python313Packages.respx
- python313Packages.respx.dist (python313Packages.respx.dist.dist)
- python313Packages.rokuecp
- python313Packages.rokuecp.dist (python313Packages.rokuecp.dist.dist)
- python313Packages.scikit-rf
- python313Packages.scikit-rf.dist (python313Packages.scikit-rf.dist.dist)
- python313Packages.semver
- python313Packages.semver.dist (python313Packages.semver.dist.dist)
- python313Packages.sensor-state-data
- python313Packages.sensor-state-data.dist (python313Packages.sensor-state-data.dist.dist)
- python313Packages.shtab
- python313Packages.shtab.dist (python313Packages.shtab.dist.dist)
- python313Packages.simple-rest-client
- python313Packages.simple-rest-client.dist (python313Packages.simple-rest-client.dist.dist)
- python313Packages.sockio
- python313Packages.sockio.dist (python313Packages.sockio.dist.dist)
- python313Packages.sure
- python313Packages.sure.dist (python313Packages.sure.dist.dist)
- python313Packages.tablib
- python313Packages.tablib.dist (python313Packages.tablib.dist.dist)
- python313Packages.tailscale
- python313Packages.tailscale.dist (python313Packages.tailscale.dist.dist)
- python313Packages.texsoup
- python313Packages.texsoup.dist (python313Packages.texsoup.dist.dist)
- python313Packages.tld
- python313Packages.tld.dist (python313Packages.tld.dist.dist)
- python313Packages.unifi-discovery
- python313Packages.unifi-discovery.dist (python313Packages.unifi-discovery.dist.dist)
- python313Packages.usb-devices
- python313Packages.usb-devices.dist (python313Packages.usb-devices.dist.dist)
- python313Packages.vdirsyncer
- python313Packages.vdirsyncer.dist (python313Packages.vdirsyncer.dist.dist)
- python313Packages.warlock
- python313Packages.warlock.dist (python313Packages.warlock.dist.dist)
- python313Packages.watchdog
- python313Packages.watchdog.dist (python313Packages.watchdog.dist.dist)
- python313Packages.wordcloud
- python313Packages.wordcloud.dist (python313Packages.wordcloud.dist.dist)

---

Error logs: `x86_64-linux`

python313Packages.clldutils
<pre>rootdir: /build/source
configfile: setup.cfg
testpaths: tests
plugins: cov-nixpkgs-stub-1.0.0, mock-3.14.0
collecting ...
collected 224 items / 1 error

==================================== ERRORS ====================================
___________________ ERROR collecting tests/test_declenum.py ____________________
tests/test_declenum.py:3: in <module>
    from clldutils.declenum import DeclEnum
/nix/store/skk7pr6klf905fx1kfvjc6z470sdc3s7-python3.13-clldutils-3.21.0/lib/python3.13/site-packages/clldutils/declenum.py:59: in <module>
    class DeclEnum(metaclass=EnumMeta):
/nix/store/skk7pr6klf905fx1kfvjc6z470sdc3s7-python3.13-clldutils-3.21.0/lib/python3.13/site-packages/clldutils/declenum.py:51: in __init__
    sym = reg[v[0]] = EnumSymbol(cls, k, *v)
E   TypeError: EnumSymbol.__init__() missing 2 required positional arguments: 'value' and 'description'
=========================== short test summary info ============================
ERROR tests/test_declenum.py - TypeError: EnumSymbol.__init__() missing 2 required positional arguments: '...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.25s ===============================</pre>

python313Packages.nikola
<pre>         ^^^^^^^^^^^
  AttributeError: 'NoneType' object has no attribute '_alive'

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

tests/test_rst_compiler.py::test_rendering_codeblock_alias[.. sourcecode:: python\n\n   import antigravity]
  /nix/store/86cfh62waga6dqzdy0iwih7h330pb9p4-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/unraisableexception.py:85: PytestUnraisableExceptionWarning: Exception ignored in: <function WeakMethod.__new__.<locals>._cb at 0x7fffed28fec0>

  Traceback (most recent call last):
    File "/nix/store/0x7sfa6nvmi9zbr94x621f834745wdls-python3-3.13.3/lib/python3.13/weakref.py", line 57, in _cb
      if self._alive:
         ^^^^^^^^^^^
  AttributeError: 'NoneType' object has no attribute '_alive'

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_command_import_wordpress.py::test_write_content_does_not_detroy_text - AssertionError: Calls not found.
= 1 failed, 498 passed, 16 skipped, 8 deselected, 5 xfailed, 173 warnings in 37.97s =</pre>
