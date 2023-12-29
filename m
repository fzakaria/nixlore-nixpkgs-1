From: "dansbandit" <dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.eiswarnung: 1.2.0 -> 2.0.0
Date: Fri, 29 Dec 2023 20:58:30 +0000
Message-ID: <277267.c1872334568@nixpkgs.nixlore.dev>
In-Reply-To: <277267@nixpkgs.nixlore.dev>
References: <277267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277267#issuecomment-1872334568
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 277267` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.eiswarnung
- python310Packages.eiswarnung.dist
- python311Packages.eiswarnung
- python311Packages.eiswarnung.dist
```
error: builder for '/nix/store/296gl5xmrbkzcwqsb1cnvv4whi5jaws8-python3.10-eiswarnung-2.0.0.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 883, in exec_module
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "/nix/store/d9fplk6fl12r1nmgaxm58yx6q5q6iixx-python3.10-eiswarnung-2.0.0/lib/python3.10/site-packages/eiswarnung/__init__.py", line 2, in <module>
       >     from .eiswarnung import Eiswarnung
       >   File "/nix/store/d9fplk6fl12r1nmgaxm58yx6q5q6iixx-python3.10-eiswarnung-2.0.0/lib/python3.10/site-packages/eiswarnung/eiswarnung.py", line 8, in <module>
       >     from typing import Any, Mapping, Self
       > ImportError: cannot import name 'Self' from 'typing' (/nix/store/zdnjnd6rvnn9xy5yqjgpqg7l8jczm65l-python3-3.10.13/lib/python3.10/typing.py)
       For full logs, run 'nix log /nix/store/296gl5xmrbkzcwqsb1cnvv4whi5jaws8-python3.10-eiswarnung-2.0.0.drv'.
error: builder for '/nix/store/3ay2gavcdk2qd24nqim8vg05fivlwj4s-python3.11-eiswarnung-2.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > ERROR tests/test_eiswarnung.py::test_internal_session - PermissionError: [Errno 1] Operation not permitted
       > ERROR tests/test_eiswarnung.py::test_timeout - PermissionError: [Errno 1] Operation not permitted
       > ERROR tests/test_eiswarnung.py::test_content_type - PermissionError: [Errno 1] Operation not permitted
       > ERROR tests/test_eiswarnung.py::test_http_error401 - PermissionError: [Errno 1] Operation not permitted
       > ERROR tests/test_eiswarnung.py::test_http_error402 - PermissionError: [Errno 1] Operation not permitted
       > ERROR tests/test_models.py::test_forecast_type0 - PermissionError: [Errno 1] Operation not permitted
       > ERROR tests/test_models.py::test_forecast_type1 - PermissionError: [Errno 1] Operation not permitted
       > ERROR tests/test_models.py::test_forecast_type2 - PermissionError: [Errno 1] Operation not permitted
       > ========================= 1 passed, 9 errors in 1.24s ==========================
       > /nix/store/ch57cwfzm3q792wsllq4f05zr9nrfc69-stdenv-darwin/setup: line 1562: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/3ay2gavcdk2qd24nqim8vg05fivlwj4s-python3.11-eiswarnung-2.0.0.drv'.
error: 2 dependencies of derivation '/nix/store/sn3pmapfpghzqlx4gyhv4wm3zhf0fsdq-review-shell.drv' failed to build
```
