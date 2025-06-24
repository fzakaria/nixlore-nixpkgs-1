From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lxml-html-clean: skip failing tests; python3Packages.trafilatura: skip failing tests, cleanup; python3Packages.html-sanitizer: skip failing test
Date: Tue, 24 Jun 2025 23:23:58 +0000
Message-ID: <419713.c3002141122@nixpkgs.nixlore.dev>
In-Reply-To: <419713@nixpkgs.nixlore.dev>
References: <419713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419713#issuecomment-3002141122
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419713`
Commit: `0849f6027ea957fe8789a4afb39437b822810c54`

---
### `x86_64-linux`

  :x: 24 packages failed to build:

- archivy
- archivy.dist
- mealie
- mealie.dist
- mediagoblin
- mediagoblin.dist
- newelle
- odoo
- odoo.dist
- odoo16
- odoo16.dist
- odoo17
- odoo17.dist
- open-web-calendar
- open-web-calendar.dist
- python312Packages.html-sanitizer
- python312Packages.html-sanitizer.dist
- python312Packages.trafilatura
- python312Packages.trafilatura.dist
- python313Packages.html-sanitizer
- python313Packages.html-sanitizer.dist
- python313Packages.trafilatura
- python313Packages.trafilatura.dist
- tandoor-recipes

  :white_check_mark: 41 packages built:

- changedetection-io
- changedetection-io.dist
- gnome-feeds
- offpunk
- offpunk.dist
- python312Packages.extruct
- python312Packages.extruct.dist
- python312Packages.html-text
- python312Packages.html-text.dist
- python312Packages.justext
- python312Packages.justext.dist
- python312Packages.lxml-html-clean
- python312Packages.lxml-html-clean.dist
- python312Packages.newspaper3k
- python312Packages.newspaper3k.dist
- python312Packages.pywebcopy
- python312Packages.pywebcopy.dist
- python312Packages.readability-lxml
- python312Packages.readability-lxml.dist
- python312Packages.recipe-scrapers
- python312Packages.recipe-scrapers.dist
- python313Packages.extruct
- python313Packages.extruct.dist
- python313Packages.html-text
- python313Packages.html-text.dist
- python313Packages.justext
- python313Packages.justext.dist
- python313Packages.lxml-html-clean
- python313Packages.lxml-html-clean.dist
- python313Packages.newspaper3k
- python313Packages.newspaper3k.dist
- python313Packages.pywebcopy
- python313Packages.pywebcopy.dist
- python313Packages.readability-lxml
- python313Packages.readability-lxml.dist
- python313Packages.recipe-scrapers
- python313Packages.recipe-scrapers.dist
- qutebrowser
- qutebrowser-qt5
- qutebrowser-qt5.dist
- qutebrowser.dist

---
### `aarch64-linux`

  :x: 39 packages failed to build:

- archivy
- archivy.dist
- changedetection-io
- changedetection-io.dist
- gnome-feeds
- mealie
- mealie.dist
- mediagoblin
- mediagoblin.dist
- newelle
- odoo
- odoo.dist
- odoo16
- odoo16.dist
- odoo17
- odoo17.dist
- offpunk
- offpunk.dist
- open-web-calendar
- open-web-calendar.dist
- python312Packages.html-sanitizer
- python312Packages.html-sanitizer.dist
- python312Packages.recipe-scrapers
- python312Packages.recipe-scrapers.dist
- python312Packages.trafilatura
- python312Packages.trafilatura.dist
- python313Packages.extruct
- python313Packages.extruct.dist
- python313Packages.html-sanitizer
- python313Packages.html-sanitizer.dist
- python313Packages.recipe-scrapers
- python313Packages.recipe-scrapers.dist
- python313Packages.trafilatura
- python313Packages.trafilatura.dist
- qutebrowser
- qutebrowser-qt5
- qutebrowser-qt5.dist
- qutebrowser.dist
- tandoor-recipes

  :white_check_mark: 26 packages built:

- python312Packages.extruct
- python312Packages.extruct.dist
- python312Packages.html-text
- python312Packages.html-text.dist
- python312Packages.justext
- python312Packages.justext.dist
- python312Packages.lxml-html-clean
- python312Packages.lxml-html-clean.dist
- python312Packages.newspaper3k
- python312Packages.newspaper3k.dist
- python312Packages.pywebcopy
- python312Packages.pywebcopy.dist
- python312Packages.readability-lxml
- python312Packages.readability-lxml.dist
- python313Packages.html-text
- python313Packages.html-text.dist
- python313Packages.justext
- python313Packages.justext.dist
- python313Packages.lxml-html-clean
- python313Packages.lxml-html-clean.dist
- python313Packages.newspaper3k
- python313Packages.newspaper3k.dist
- python313Packages.pywebcopy
- python313Packages.pywebcopy.dist
- python313Packages.readability-lxml
- python313Packages.readability-lxml.dist

---
### `x86_64-darwin`

  :x: 55 packages failed to build:

- archivy
- archivy.dist
- changedetection-io
- changedetection-io.dist
- mealie
- mealie.dist
- mediagoblin
- mediagoblin.dist
- odoo
- odoo.dist
- odoo16
- odoo16.dist
- odoo17
- odoo17.dist
- offpunk
- offpunk.dist
- python312Packages.extruct
- python312Packages.extruct.dist
- python312Packages.html-sanitizer
- python312Packages.html-sanitizer.dist
- python312Packages.justext
- python312Packages.justext.dist
- python312Packages.newspaper3k
- python312Packages.newspaper3k.dist
- python312Packages.pywebcopy
- python312Packages.pywebcopy.dist
- python312Packages.readability-lxml
- python312Packages.readability-lxml.dist
- python312Packages.recipe-scrapers
- python312Packages.recipe-scrapers.dist
- python312Packages.trafilatura
- python312Packages.trafilatura.dist
- python313Packages.extruct
- python313Packages.extruct.dist
- python313Packages.html-sanitizer
- python313Packages.html-sanitizer.dist
- python313Packages.html-text
- python313Packages.html-text.dist
- python313Packages.justext
- python313Packages.justext.dist
- python313Packages.newspaper3k
- python313Packages.newspaper3k.dist
- python313Packages.pywebcopy
- python313Packages.pywebcopy.dist
- python313Packages.readability-lxml
- python313Packages.readability-lxml.dist
- python313Packages.recipe-scrapers
- python313Packages.recipe-scrapers.dist
- python313Packages.trafilatura
- python313Packages.trafilatura.dist
- qutebrowser
- qutebrowser-qt5
- qutebrowser-qt5.dist
- qutebrowser.dist
- tandoor-recipes

  :white_check_mark: 6 packages built:

- python312Packages.html-text
- python312Packages.html-text.dist
- python312Packages.lxml-html-clean
- python312Packages.lxml-html-clean.dist
- python313Packages.lxml-html-clean
- python313Packages.lxml-html-clean.dist

---
### `aarch64-darwin`

  :x: 49 packages failed to build:

- archivy
- archivy.dist
- changedetection-io
- changedetection-io.dist
- mealie
- mealie.dist
- mediagoblin
- mediagoblin.dist
- offpunk
- offpunk.dist
- python312Packages.extruct
- python312Packages.extruct.dist
- python312Packages.html-sanitizer
- python312Packages.html-sanitizer.dist
- python312Packages.html-text
- python312Packages.html-text.dist
- python312Packages.justext
- python312Packages.justext.dist
- python312Packages.newspaper3k
- python312Packages.newspaper3k.dist
- python312Packages.pywebcopy
- python312Packages.pywebcopy.dist
- python312Packages.recipe-scrapers
- python312Packages.recipe-scrapers.dist
- python312Packages.trafilatura
- python312Packages.trafilatura.dist
- python313Packages.extruct
- python313Packages.extruct.dist
- python313Packages.html-sanitizer
- python313Packages.html-sanitizer.dist
- python313Packages.html-text
- python313Packages.html-text.dist
- python313Packages.justext
- python313Packages.justext.dist
- python313Packages.newspaper3k
- python313Packages.newspaper3k.dist
- python313Packages.pywebcopy
- python313Packages.pywebcopy.dist
- python313Packages.readability-lxml
- python313Packages.readability-lxml.dist
- python313Packages.recipe-scrapers
- python313Packages.recipe-scrapers.dist
- python313Packages.trafilatura
- python313Packages.trafilatura.dist
- qutebrowser
- qutebrowser-qt5
- qutebrowser-qt5.dist
- qutebrowser.dist
- tandoor-recipes

  :white_check_mark: 6 packages built:

- python312Packages.lxml-html-clean
- python312Packages.lxml-html-clean.dist
- python312Packages.readability-lxml
- python312Packages.readability-lxml.dist
- python313Packages.lxml-html-clean
- python313Packages.lxml-html-clean.dist

---

Error logs: `x86_64-linux`

newelle
<pre>copying path '/nix/store/qq6sz80vzm6nfvvzf27sypvzzs65zxi6-python3.13-pip-install-test-0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/080xadlmarmbsi497asbqhzvzk3y8p7a-python3.13-speechrecognition-3.14.3' from 'https://cache.nixos.org'...
Connection to build-box.nix-community.org closed by remote host.</pre>

odoo
<pre>copying odoo/addons/spreadsheet/tests/test_currency.py -> build/lib/odoo/addons/spreadsheet/tests
creating build/lib/odoo/addons/spreadsheet/utils
copying odoo/addons/spreadsheet/utils/__init__.py -> build/lib/odoo/addons/spreadsheet/utils
copying odoo/addons/spreadsheet/utils/validate_data.py -> build/lib/odoo/addons/spreadsheet/utils
copying odoo/addons/spreadsheet/utils/formatting.py -> build/lib/odoo/addons/spreadsheet/utils
creating build/lib/odoo/addons/payment_razorpay_oauth/models
copying odoo/addons/payment_razorpay_oauth/models/__init__.py -> build/lib/odoo/addons/payment_razorpay_oauth/models
copying odoo/addons/payment_razorpay_oauth/models/payment_provider.py -> build/lib/odoo/addons/payment_razorpay_oauth/models
creating build/lib/odoo/addons/payment_razorpay_oauth/controllers
copying odoo/addons/payment_razorpay_oauth/controllers/__init__.py -> build/lib/odoo/addons/payment_razorpay_oauth/controllers
copying odoo/addons/payment_razorpay_oauth/controllers/onboarding.py -> build/lib/odoo/addons/payment_razorpay_oauth/controllers
creating build/lib/odoo/addons/purchase_requisition_sale/tests
copying odoo/addons/purchase_requisition_sale/tests/test_purchase_requisition_sale.py -> build/lib/odoo/addons/purchase_requisition_sale/tests
copying odoo/addons/purchase_requisition_sale/tests/__init__.py -> build/lib/odoo/addons/purchase_requisition_sale/tests
creating build/lib/odoo/addons/purchase_requisition_sale/wizard
copying odoo/addons/purchase_requisition_sale/wizard/purchase_requisition_create_alternative.py -> build/lib/odoo/addons/purchase_requisition_sale/wizard
copying odoo/addons/purchase_requisition_sale/wizard/__init__.py -> build/lib/odoo/addons/purchase_requisition_sale/wizard
creating build/lib/odoo/addons/website_sale_mass_mailing/models
copying odoo/addons/website_sale_mass_mailing/models/website.py -> build/lib/odoo/addons/website_sale_mass_mailing/models
copying odoo/addo</pre>

odoo16
<pre>copying odoo/addons/l10n_in_edi_ewaybill/tests/test_edi_ewaybill_json.py -> build/lib/odoo/addons/l10n_in_edi_ewaybill/tests
creating build/lib/odoo/addons/l10n_in_edi_ewaybill/demo
copying odoo/addons/l10n_in_edi_ewaybill/demo/__init__.py -> build/lib/odoo/addons/l10n_in_edi_ewaybill/demo
copying odoo/addons/l10n_in_edi_ewaybill/demo/chart_template.py -> build/lib/odoo/addons/l10n_in_edi_ewaybill/demo
creating build/lib/odoo/addons/website_event_jitsi/models
copying odoo/addons/website_event_jitsi/models/__init__.py -> build/lib/odoo/addons/website_event_jitsi/models
copying odoo/addons/website_event_jitsi/models/res_config_settings.py -> build/lib/odoo/addons/website_event_jitsi/models
creating build/lib/odoo/addons/hw_drivers/controllers
copying odoo/addons/hw_drivers/controllers/driver.py -> build/lib/odoo/addons/hw_drivers/controllers
copying odoo/addons/hw_drivers/controllers/__init__.py -> build/lib/odoo/addons/hw_drivers/controllers
copying odoo/addons/hw_drivers/controllers/proxy.py -> build/lib/odoo/addons/hw_drivers/controllers
creating build/lib/odoo/addons/hr_expense/models
copying odoo/addons/hr_expense/models/ir_attachment.py -> build/lib/odoo/addons/hr_expense/models
copying odoo/addons/hr_expense/models/account_move_line.py -> build/lib/odoo/addons/hr_expense/models
copying odoo/addons/hr_expense/models/hr_employee.py -> build/lib/odoo/addons/hr_expense/models
copying odoo/addons/hr_expense/models/account_move.py -> build/lib/odoo/addons/hr_expense/models
copying odoo/addons/hr_expense/models/product_template.py -> build/lib/odoo/addons/hr_expense/models
copying odoo/addons/hr_expense/models/hr_department.py -> build/lib/odoo/addons/hr_expense/models
copying odoo/addons/hr_expense/models/hr_expense.py -> build/lib/odoo/addons/hr_expense/models
copying odoo</pre>

open-web-calendar
<pre>open_web_calendar/test/test_issue_468_encryption.py .................... [ 46%]
......                                                                   [ 49%]
open_web_calendar/test/test_issue_631_escape_raw_content.py ............ [ 55%]
......                                                                   [ 58%]
open_web_calendar/test/test_issue_680_show_attendees_and_organizer.py .. [ 59%]
..s                                                                      [ 60%]
open_web_calendar/test/test_issue_71_add_javascript.py ....              [ 62%]
open_web_calendar/test/test_special_timezones.py .........               [ 66%]
open_web_calendar/test/test_specification.py .............               [ 72%]
open_web_calendar/test/test_translations.py ............................ [ 86%]
.....                                                                    [ 88%]
open_web_calendar/test/test_url_cache.py ....                            [ 90%]
open_web_calendar/test/test_url_capability.py ............               [ 96%]
open_web_calendar/test/test_version.py ........                          [100%]

======================== 208 passed, 3 skipped in 4.47s ========================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
Connection to build-box.nix-community.org closed by remote host.</pre>

python312Packages.html-sanitizer
<pre>                    "something
somethingelse    ",
                ),
            ],
            sanitizer=sanitizer,
        )

html_sanitizer/tests.py:424:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
html_sanitizer/tests.py:15: in run_tests
    self.assertEqual(
E   AssertionError: 'Hell[31 chars]o. This is a tabled line.Hello.This is beginning of the end.\n' != 'Hell[31 chars]o. This is a tabled line.Hello.This is beginning of the end.\r'
E     Hello This is a paragraph.
E   -   Hello. This is a tabled line.Hello.This is beginning of the end.
E   +   Hello. This is a tabled line.Hello.This is beginning of the end.
E   ?                                                                   +
E   -
E    : b"Cleaning 'Hello This is a paragraph. \\n\\tHello. This is a tabled line.Hello.This is beginning of the end.\\r', expected 'Hello This is a paragraph. \\n\\tHello. This is a tabled line.Hello.This is beginning of the end.\\r' but got 'Hello This is a paragraph. \\n\\tHello. This is a tabled line.Hello.This is beginning of the end.\\n'"
=========================== short test summary info ============================
FAILED html_sanitizer/tests.py::SanitizerTestCase::test_keep_typographic_whitespace - AssertionError: 'Hell[31 chars]o. This is a tabled line.Hello.This is begin...
================== 1 failed, 33 passed, 2 deselected in 0.08s ==================</pre>

python312Packages.trafilatura
<pre>Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: trafilatura
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_cli_pipeline\)\ and\ not\ \(test_crawl_page\)\ and\ not\ \(test_download\)\ and\ not\ \(test_feeds_helpers\)\ and\ not\ \(test_fetch\)\ and\ not\ \(test_input_type\)\ and\ not\ \(test_is_live_page\)\ and\ not\ \(test_meta_redirections\)\ and\ not\ \(test_probing\)\ and\ not\ \(test_queue\)\ and\ not\ \(test_redirection\)\ and\ not\ \(test_whole\)
============================= test session starts ==============================
platform linux -- Python 3.12.11, pytest-8.3.5, pluggy-1.6.0
rootdir: /build/trafilatura-2.0.0
configfile: pyproject.toml
testpaths: tests/*test*.py
collecting ...
collecting 13 items
collecting 81 items
collected 89 items / 12 deselected / 77 selected

tests/baseline_tests.py ..                                               [  2%]
tests/cli_tests.py .</pre>

tandoor-recipes
<pre>Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ad8w0p0kzi9hrdmp58xdrr27zaswnkxq-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/yarn.lock"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/qrcp1ssyxivaammr6k20kshib4m6b6pk-pytest-xdist.patch
patching file pytest.ini
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }</pre>

---

Error logs: `aarch64-linux`

open-web-calendar
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/p13kw60d42qx1gd0arwqs59jzkh5b3b8-open-web-calendar-1.49
checking for references to /build/ in /nix/store/p13kw60d42qx1gd0arwqs59jzkh5b3b8-open-web-calendar-1.49...
patching script interpreter paths in /nix/store/p13kw60d42qx1gd0arwqs59jzkh5b3b8-open-web-calendar-1.49
/nix/store/p13kw60d42qx1gd0arwqs59jzkh5b3b8-open-web-calendar-1.49/lib/python3.13/site-packages/open_web_calendar/__main__.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/avgafrfq80hx92p98m60wh2khmnmxrzc-python3-3.13.4/bin/python3"
/nix/store/p13kw60d42qx1gd0arwqs59jzkh5b3b8-open-web-calendar-1.49/lib/python3.13/site-packages/open_web_calendar/app.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/avgafrfq80hx92p98m60wh2khmnmxrzc-python3-3.13.4/bin/python3"
stripping (with command strip and flags -S -p) in  /nix/store/p13kw60d42qx1gd0arwqs59jzkh5b3b8-open-web-calendar-1.49/lib /nix/store/p13kw60d42qx1gd0arwqs59jzkh5b3b8-open-web-calendar-1.49/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/hgkkag9m9i15x310207zxmf9csqf1rmk-open-web-calendar-1.49-dist
checking for references to /build/ in /nix/store/hgkkag9m9i15x310207zxmf9csqf1rmk-open-web-calendar-1.49-dist...
patching script interpreter paths in /nix/store/hgkkag9m9i15x310207zxmf9csqf1rmk-open-web-calendar-1.49-dist
Rewriting #!/nix/store/avgafrfq80hx92p98m60wh2khmnmxrzc-python3-3.13.4/bin/python3.13 to #!/nix/store/avgafrfq80hx92p98m60wh2khmnmxrzc-python3-3.13.4
wrapping `/nix/store/p13kw60d42qx1gd0arwqs59jzkh5b3b8-open-web-calendar-1.49/bin/open-web-calendar'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: open_web_calendar.app</pre>

python312Packages.html-sanitizer
<pre>                    "something
somethingelse    ",
                ),
            ],
            sanitizer=sanitizer,
        )

html_sanitizer/tests.py:424:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
html_sanitizer/tests.py:15: in run_tests
    self.assertEqual(
E   AssertionError: 'Hell[31 chars]o. This is a tabled line.Hello.This is beginning of the end.\n' != 'Hell[31 chars]o. This is a tabled line.Hello.This is beginning of the end.\r'
E     Hello This is a paragraph.
E   -   Hello. This is a tabled line.Hello.This is beginning of the end.
E   +   Hello. This is a tabled line.Hello.This is beginning of the end.
E   ?                                                                   +
E   -
E    : b"Cleaning 'Hello This is a paragraph. \\n\\tHello. This is a tabled line.Hello.This is beginning of the end.\\r', expected 'Hello This is a paragraph. \\n\\tHello. This is a tabled line.Hello.This is beginning of the end.\\r' but got 'Hello This is a paragraph. \\n\\tHello. This is a tabled line.Hello.This is beginning of the end.\\n'"
=========================== short test summary info ============================
FAILED html_sanitizer/tests.py::SanitizerTestCase::test_keep_typographic_whitespace - AssertionError: 'Hell[31 chars]o. This is a tabled line.Hello.This is begin...
================== 1 failed, 33 passed, 2 deselected in 0.13s ==================</pre>

---

Error logs: `aarch64-darwin`

python312Packages.html-sanitizer
<pre>                    "something
somethingelse    ",
                ),
            ],
            sanitizer=sanitizer,
        )

html_sanitizer/tests.py:424:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
html_sanitizer/tests.py:15: in run_tests
    self.assertEqual(
E   AssertionError: 'Hell[31 chars]o. This is a tabled line.Hello.This is beginning of the end.\n' != 'Hell[31 chars]o. This is a tabled line.Hello.This is beginning of the end.\r'
E     Hello This is a paragraph.
E   -   Hello. This is a tabled line.Hello.This is beginning of the end.
E   +   Hello. This is a tabled line.Hello.This is beginning of the end.
E   ?                                                                   +
E   -
E    : b"Cleaning 'Hello This is a paragraph. \\n\\tHello. This is a tabled line.Hello.This is beginning of the end.\\r', expected 'Hello This is a paragraph. \\n\\tHello. This is a tabled line.Hello.This is beginning of the end.\\r' but got 'Hello This is a paragraph. \\n\\tHello. This is a tabled line.Hello.This is beginning of the end.\\n'"
=========================== short test summary info ============================
FAILED html_sanitizer/tests.py::SanitizerTestCase::test_keep_typographic_whitespace - AssertionError: 'Hell[31 chars]o. This is a tabled line.Hello.This is begin...
================== 1 failed, 33 passed, 2 deselected in 0.06s ==================</pre>
