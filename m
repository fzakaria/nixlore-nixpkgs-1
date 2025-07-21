From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pathvalidate: 3.2.3 -> 3.3.1
Date: Mon, 21 Jul 2025 23:09:05 +0000
Message-ID: <422984.c3099804985@nixpkgs.nixlore.dev>
In-Reply-To: <422984@nixpkgs.nixlore.dev>
References: <422984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422984#issuecomment-3099804985
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 422984`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/16430005817

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.osxphotos
- python312Packages.osxphotos.dist
- python313Packages.osxphotos
- python313Packages.osxphotos.dist

  :white_check_mark: 62 packages built:

- alpaca
- bottles
- bottles-unwrapped
- electron-cash
- electron-cash.dist
- frigate
- gam
- home-assistant-component-tests.abode
- octoprint
- octoprint.dist
- paperless-ngx
- paperless-ngx.dist
- python312Packages.dfdiskcache
- python312Packages.dfdiskcache.dist
- python312Packages.jaraco-abode
- python312Packages.jaraco-abode.dist
- python312Packages.jaraco-net
- python312Packages.jaraco-net.dist
- python312Packages.lm-eval
- python312Packages.lm-eval.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.pathvalidate
- python312Packages.pathvalidate.dist
- python312Packages.pytablewriter
- python312Packages.pytablewriter.dist
- python312Packages.pytest-md-report
- python312Packages.pytest-md-report.dist
- python312Packages.riscof
- python312Packages.riscof.dist
- python312Packages.riscv-isac
- python312Packages.riscv-isac.dist
- python312Packages.simplesqlite
- python312Packages.simplesqlite.dist
- python313Packages.dfdiskcache
- python313Packages.dfdiskcache.dist
- python313Packages.jaraco-abode
- python313Packages.jaraco-abode.dist
- python313Packages.jaraco-net
- python313Packages.jaraco-net.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.pathvalidate
- python313Packages.pathvalidate.dist
- python313Packages.pytablewriter
- python313Packages.pytablewriter.dist
- python313Packages.pytest-md-report
- python313Packages.pytest-md-report.dist
- python313Packages.riscof
- python313Packages.riscof.dist
- python313Packages.riscv-isac
- python313Packages.riscv-isac.dist
- python313Packages.simplesqlite
- python313Packages.simplesqlite.dist
- pytr
- pytr.dist
- sbomnix
- sbomnix.dist
- scdl
- scdl.dist
- streamrip
- streamrip.dist

---

Error logs: `x86_64-linux`

python312Packages.osxphotos
<pre>    if requirement.marker and not requirement.marker.evaluate():
                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dldqpvvy1fqi1z7p5k3xmydp8qa4lx10-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/markers.py", line 347, in evaluate
    return _evaluate_markers(
           ^^^^^^^^^^^^^^^^^^
  File "/nix/store/dldqpvvy1fqi1z7p5k3xmydp8qa4lx10-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/markers.py", line 239, in _evaluate_markers
    groups[-1].append(_eval_op(lhs_value, op, rhs_value))
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dldqpvvy1fqi1z7p5k3xmydp8qa4lx10-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/markers.py", line 187, in _eval_op
    return spec.contains(lhs, prereleases=True)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dldqpvvy1fqi1z7p5k3xmydp8qa4lx10-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/specifiers.py", line 552, in contains
    normalized_item = _coerce_version(item)
                      ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dldqpvvy1fqi1z7p5k3xmydp8qa4lx10-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/specifiers.py", line 28, in _coerce_version
    version = Version(version)
              ^^^^^^^^^^^^^^^^
  File "/nix/store/dldqpvvy1fqi1z7p5k3xmydp8qa4lx10-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/version.py", line 202, in __init__
    raise InvalidVersion(f"Invalid version: {version!r}")
packaging.version.InvalidVersion: Invalid version: '6.11.0-1018-azure'</pre>

python313Packages.osxphotos
<pre>  File "/nix/store/3fqlfqqb53qif2b17005n2qvkjq5d8v8-python-runtime-deps-check-hook.py", line 69, in test_requirement
    if requirement.marker and not requirement.marker.evaluate():
                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/zispxc5k3cg406xpd66f9wrfqrp25jrk-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py", line 347, in evaluate
    return _evaluate_markers(
        self._markers, _repair_python_full_version(current_environment)
    )
  File "/nix/store/zispxc5k3cg406xpd66f9wrfqrp25jrk-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py", line 239, in _evaluate_markers
    groups[-1].append(_eval_op(lhs_value, op, rhs_value))
                      ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zispxc5k3cg406xpd66f9wrfqrp25jrk-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py", line 187, in _eval_op
    return spec.contains(lhs, prereleases=True)
           ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zispxc5k3cg406xpd66f9wrfqrp25jrk-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/specifiers.py", line 552, in contains
    normalized_item = _coerce_version(item)
  File "/nix/store/zispxc5k3cg406xpd66f9wrfqrp25jrk-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/specifiers.py", line 28, in _coerce_version
    version = Version(version)
  File "/nix/store/zispxc5k3cg406xpd66f9wrfqrp25jrk-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/version.py", line 202, in __init__
    raise InvalidVersion(f"Invalid version: {version!r}")
packaging.version.InvalidVersion: Invalid version: '6.11.0-1018-azure'</pre>

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- paperless-ngx
- paperless-ngx.dist
- python312Packages.osxphotos
- python312Packages.osxphotos.dist
- python313Packages.osxphotos
- python313Packages.osxphotos.dist

  :white_check_mark: 55 packages built:

- bottles
- bottles-unwrapped
- electron-cash
- electron-cash.dist
- frigate
- gam
- home-assistant-component-tests.abode
- octoprint
- octoprint.dist
- python312Packages.dfdiskcache
- python312Packages.dfdiskcache.dist
- python312Packages.jaraco-abode
- python312Packages.jaraco-abode.dist
- python312Packages.jaraco-net
- python312Packages.jaraco-net.dist
- python312Packages.lm-eval
- python312Packages.lm-eval.dist
- python312Packages.pathvalidate
- python312Packages.pathvalidate.dist
- python312Packages.pytablewriter
- python312Packages.pytablewriter.dist
- python312Packages.pytest-md-report
- python312Packages.pytest-md-report.dist
- python312Packages.riscof
- python312Packages.riscof.dist
- python312Packages.riscv-isac
- python312Packages.riscv-isac.dist
- python312Packages.simplesqlite
- python312Packages.simplesqlite.dist
- python313Packages.dfdiskcache
- python313Packages.dfdiskcache.dist
- python313Packages.jaraco-abode
- python313Packages.jaraco-abode.dist
- python313Packages.jaraco-net
- python313Packages.jaraco-net.dist
- python313Packages.pathvalidate
- python313Packages.pathvalidate.dist
- python313Packages.pytablewriter
- python313Packages.pytablewriter.dist
- python313Packages.pytest-md-report
- python313Packages.pytest-md-report.dist
- python313Packages.riscof
- python313Packages.riscof.dist
- python313Packages.riscv-isac
- python313Packages.riscv-isac.dist
- python313Packages.simplesqlite
- python313Packages.simplesqlite.dist
- pytr
- pytr.dist
- sbomnix
- sbomnix.dist
- scdl
- scdl.dist
- streamrip
- streamrip.dist

---

Error logs: `aarch64-linux`

python312Packages.osxphotos
<pre>    if requirement.marker and not requirement.marker.evaluate():
                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/74b846r3wnqkpjyhv4vh5pxl6bvkjyyb-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/markers.py", line 347, in evaluate
    return _evaluate_markers(
           ^^^^^^^^^^^^^^^^^^
  File "/nix/store/74b846r3wnqkpjyhv4vh5pxl6bvkjyyb-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/markers.py", line 239, in _evaluate_markers
    groups[-1].append(_eval_op(lhs_value, op, rhs_value))
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/74b846r3wnqkpjyhv4vh5pxl6bvkjyyb-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/markers.py", line 187, in _eval_op
    return spec.contains(lhs, prereleases=True)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/74b846r3wnqkpjyhv4vh5pxl6bvkjyyb-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/specifiers.py", line 552, in contains
    normalized_item = _coerce_version(item)
                      ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/74b846r3wnqkpjyhv4vh5pxl6bvkjyyb-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/specifiers.py", line 28, in _coerce_version
    version = Version(version)
              ^^^^^^^^^^^^^^^^
  File "/nix/store/74b846r3wnqkpjyhv4vh5pxl6bvkjyyb-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/version.py", line 202, in __init__
    raise InvalidVersion(f"Invalid version: {version!r}")
packaging.version.InvalidVersion: Invalid version: '6.11.0-1015-azure'</pre>

python313Packages.osxphotos
<pre>  File "/nix/store/3fqlfqqb53qif2b17005n2qvkjq5d8v8-python-runtime-deps-check-hook.py", line 69, in test_requirement
    if requirement.marker and not requirement.marker.evaluate():
                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/iab4vrc2kw1cv945p3gp8pi53nx9j2b2-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py", line 347, in evaluate
    return _evaluate_markers(
        self._markers, _repair_python_full_version(current_environment)
    )
  File "/nix/store/iab4vrc2kw1cv945p3gp8pi53nx9j2b2-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py", line 239, in _evaluate_markers
    groups[-1].append(_eval_op(lhs_value, op, rhs_value))
                      ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/iab4vrc2kw1cv945p3gp8pi53nx9j2b2-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py", line 187, in _eval_op
    return spec.contains(lhs, prereleases=True)
           ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/iab4vrc2kw1cv945p3gp8pi53nx9j2b2-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/specifiers.py", line 552, in contains
    normalized_item = _coerce_version(item)
  File "/nix/store/iab4vrc2kw1cv945p3gp8pi53nx9j2b2-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/specifiers.py", line 28, in _coerce_version
    version = Version(version)
  File "/nix/store/iab4vrc2kw1cv945p3gp8pi53nx9j2b2-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/version.py", line 202, in __init__
    raise InvalidVersion(f"Invalid version: {version!r}")
packaging.version.InvalidVersion: Invalid version: '6.11.0-1015-azure'</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 50 packages failed to build:

- alpaca
- electron-cash
- electron-cash.dist
- gam
- octoprint
- octoprint.dist
- python312Packages.dfdiskcache
- python312Packages.dfdiskcache.dist
- python312Packages.jaraco-abode
- python312Packages.jaraco-abode.dist
- python312Packages.jaraco-net
- python312Packages.jaraco-net.dist
- python312Packages.lm-eval
- python312Packages.lm-eval.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.pytablewriter
- python312Packages.pytablewriter.dist
- python312Packages.pytest-md-report
- python312Packages.pytest-md-report.dist
- python312Packages.riscof
- python312Packages.riscof.dist
- python312Packages.riscv-isac
- python312Packages.riscv-isac.dist
- python313Packages.dfdiskcache
- python313Packages.dfdiskcache.dist
- python313Packages.jaraco-abode
- python313Packages.jaraco-abode.dist
- python313Packages.jaraco-net
- python313Packages.jaraco-net.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.pytablewriter
- python313Packages.pytablewriter.dist
- python313Packages.pytest-md-report
- python313Packages.pytest-md-report.dist
- python313Packages.riscof
- python313Packages.riscof.dist
- python313Packages.riscv-isac
- python313Packages.riscv-isac.dist
- python313Packages.simplesqlite
- python313Packages.simplesqlite.dist
- pytr
- pytr.dist
- sbomnix
- sbomnix.dist
- scdl
- scdl.dist
- streamrip
- streamrip.dist

  :white_check_mark: 6 packages built:

- python312Packages.pathvalidate
- python312Packages.pathvalidate.dist
- python312Packages.simplesqlite
- python312Packages.simplesqlite.dist
- python313Packages.pathvalidate
- python313Packages.pathvalidate.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 49 packages failed to build:

- alpaca
- electron-cash
- electron-cash.dist
- octoprint
- octoprint.dist
- python312Packages.dfdiskcache
- python312Packages.dfdiskcache.dist
- python312Packages.jaraco-abode
- python312Packages.jaraco-abode.dist
- python312Packages.jaraco-net
- python312Packages.jaraco-net.dist
- python312Packages.lm-eval
- python312Packages.lm-eval.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.pytablewriter
- python312Packages.pytablewriter.dist
- python312Packages.pytest-md-report
- python312Packages.pytest-md-report.dist
- python312Packages.riscof
- python312Packages.riscof.dist
- python312Packages.riscv-isac
- python312Packages.riscv-isac.dist
- python313Packages.dfdiskcache
- python313Packages.dfdiskcache.dist
- python313Packages.jaraco-abode
- python313Packages.jaraco-abode.dist
- python313Packages.jaraco-net
- python313Packages.jaraco-net.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.pytablewriter
- python313Packages.pytablewriter.dist
- python313Packages.pytest-md-report
- python313Packages.pytest-md-report.dist
- python313Packages.riscof
- python313Packages.riscof.dist
- python313Packages.riscv-isac
- python313Packages.riscv-isac.dist
- python313Packages.simplesqlite
- python313Packages.simplesqlite.dist
- pytr
- pytr.dist
- sbomnix
- sbomnix.dist
- scdl
- scdl.dist
- streamrip
- streamrip.dist

  :white_check_mark: 7 packages built:

- gam
- python312Packages.pathvalidate
- python312Packages.pathvalidate.dist
- python312Packages.simplesqlite
- python312Packages.simplesqlite.dist
- python313Packages.pathvalidate
- python313Packages.pathvalidate.dist
