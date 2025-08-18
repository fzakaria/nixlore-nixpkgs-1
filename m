From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pathvalidate: 3.2.3 -> 3.3.1
Date: Mon, 18 Aug 2025 22:22:12 +0000
Message-ID: <422984.c3198597249@nixpkgs.nixlore.dev>
In-Reply-To: <422984@nixpkgs.nixlore.dev>
References: <422984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422984#issuecomment-3198597249
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 422984`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17053630154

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
  File "/nix/store/mppyx3gwvwwrp6qsggnxrr7gd4xww8hx-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/markers.py", line 347, in evaluate
    return _evaluate_markers(
           ^^^^^^^^^^^^^^^^^^
  File "/nix/store/mppyx3gwvwwrp6qsggnxrr7gd4xww8hx-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/markers.py", line 239, in _evaluate_markers
    groups[-1].append(_eval_op(lhs_value, op, rhs_value))
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/mppyx3gwvwwrp6qsggnxrr7gd4xww8hx-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/markers.py", line 187, in _eval_op
    return spec.contains(lhs, prereleases=True)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/mppyx3gwvwwrp6qsggnxrr7gd4xww8hx-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/specifiers.py", line 552, in contains
    normalized_item = _coerce_version(item)
                      ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/mppyx3gwvwwrp6qsggnxrr7gd4xww8hx-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/specifiers.py", line 28, in _coerce_version
    version = Version(version)
              ^^^^^^^^^^^^^^^^
  File "/nix/store/mppyx3gwvwwrp6qsggnxrr7gd4xww8hx-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/version.py", line 202, in __init__
    raise InvalidVersion(f"Invalid version: {version!r}")
packaging.version.InvalidVersion: Invalid version: '6.11.0-1018-azure'</pre>

python313Packages.osxphotos
<pre>  File "/nix/store/3fqlfqqb53qif2b17005n2qvkjq5d8v8-python-runtime-deps-check-hook.py", line 69, in test_requirement
    if requirement.marker and not requirement.marker.evaluate():
                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/rbz5fw5ykmaizfsa2cimbnr1zf2xx808-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py", line 347, in evaluate
    return _evaluate_markers(
        self._markers, _repair_python_full_version(current_environment)
    )
  File "/nix/store/rbz5fw5ykmaizfsa2cimbnr1zf2xx808-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py", line 239, in _evaluate_markers
    groups[-1].append(_eval_op(lhs_value, op, rhs_value))
                      ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rbz5fw5ykmaizfsa2cimbnr1zf2xx808-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py", line 187, in _eval_op
    return spec.contains(lhs, prereleases=True)
           ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rbz5fw5ykmaizfsa2cimbnr1zf2xx808-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/specifiers.py", line 552, in contains
    normalized_item = _coerce_version(item)
  File "/nix/store/rbz5fw5ykmaizfsa2cimbnr1zf2xx808-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/specifiers.py", line 28, in _coerce_version
    version = Version(version)
  File "/nix/store/rbz5fw5ykmaizfsa2cimbnr1zf2xx808-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/version.py", line 202, in __init__
    raise InvalidVersion(f"Invalid version: {version!r}")
packaging.version.InvalidVersion: Invalid version: '6.11.0-1018-azure'</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.osxphotos
- python312Packages.osxphotos.dist
- python313Packages.osxphotos
- python313Packages.osxphotos.dist

  :white_check_mark: 57 packages built:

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
  File "/nix/store/y1ccyjdij8v9nyimljqwxhghcjx9bvbm-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/markers.py", line 347, in evaluate
    return _evaluate_markers(
           ^^^^^^^^^^^^^^^^^^
  File "/nix/store/y1ccyjdij8v9nyimljqwxhghcjx9bvbm-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/markers.py", line 239, in _evaluate_markers
    groups[-1].append(_eval_op(lhs_value, op, rhs_value))
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/y1ccyjdij8v9nyimljqwxhghcjx9bvbm-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/markers.py", line 187, in _eval_op
    return spec.contains(lhs, prereleases=True)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/y1ccyjdij8v9nyimljqwxhghcjx9bvbm-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/specifiers.py", line 552, in contains
    normalized_item = _coerce_version(item)
                      ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/y1ccyjdij8v9nyimljqwxhghcjx9bvbm-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/specifiers.py", line 28, in _coerce_version
    version = Version(version)
              ^^^^^^^^^^^^^^^^
  File "/nix/store/y1ccyjdij8v9nyimljqwxhghcjx9bvbm-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/version.py", line 202, in __init__
    raise InvalidVersion(f"Invalid version: {version!r}")
packaging.version.InvalidVersion: Invalid version: '6.11.0-1015-azure'</pre>

python313Packages.osxphotos
<pre>  File "/nix/store/3fqlfqqb53qif2b17005n2qvkjq5d8v8-python-runtime-deps-check-hook.py", line 69, in test_requirement
    if requirement.marker and not requirement.marker.evaluate():
                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/xb3mpcg14vmgdayhdm9ca6ppqlv7gpqd-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py", line 347, in evaluate
    return _evaluate_markers(
        self._markers, _repair_python_full_version(current_environment)
    )
  File "/nix/store/xb3mpcg14vmgdayhdm9ca6ppqlv7gpqd-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py", line 239, in _evaluate_markers
    groups[-1].append(_eval_op(lhs_value, op, rhs_value))
                      ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xb3mpcg14vmgdayhdm9ca6ppqlv7gpqd-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py", line 187, in _eval_op
    return spec.contains(lhs, prereleases=True)
           ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xb3mpcg14vmgdayhdm9ca6ppqlv7gpqd-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/specifiers.py", line 552, in contains
    normalized_item = _coerce_version(item)
  File "/nix/store/xb3mpcg14vmgdayhdm9ca6ppqlv7gpqd-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/specifiers.py", line 28, in _coerce_version
    version = Version(version)
  File "/nix/store/xb3mpcg14vmgdayhdm9ca6ppqlv7gpqd-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/version.py", line 202, in __init__
    raise InvalidVersion(f"Invalid version: {version!r}")
packaging.version.InvalidVersion: Invalid version: '6.11.0-1015-azure'</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 54 packages failed to build:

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

  :white_check_mark: 2 packages built:

- python313Packages.pathvalidate
- python313Packages.pathvalidate.dist

---

Error logs: `x86_64-darwin`

python312Packages.pathvalidate
<pre>Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pathvalidate-3.3.1-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed pathvalidate-3.3.1-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/build/nix-build-python3.12-pathvalidate-3.3.1.drv-22741-236906064/ in /nix/store/blnzbbsyyiv0z369nc9pnqjzm17n4w3d-python3.12-pathvalidate-3.3.1...
patching script interpreter paths in /nix/store/blnzbbsyyiv0z369nc9pnqjzm17n4w3d-python3.12-pathvalidate-3.3.1
stripping (with command strip and flags -S) in  /nix/store/blnzbbsyyiv0z369nc9pnqjzm17n4w3d-python3.12-pathvalidate-3.3.1/lib</pre>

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
- python313Packages.pytablewriter
- python313Packages.pytablewriter.dist
- python313Packages.pytest-md-report
- python313Packages.pytest-md-report.dist
- python313Packages.riscof
- python313Packages.riscof.dist
- python313Packages.riscv-isac
- python313Packages.riscv-isac.dist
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
- python313Packages.pathvalidate
- python313Packages.pathvalidate.dist
- python313Packages.simplesqlite
- python313Packages.simplesqlite.dist

---

Error logs: `aarch64-darwin`

octoprint
<pre>adding 'octoprint-1.11.2.dist-info/WHEEL'
adding 'octoprint-1.11.2.dist-info/entry_points.txt'
adding 'octoprint-1.11.2.dist-info/top_level.txt'
adding 'octoprint-1.11.2.dist-info/RECORD'
removing build/bdist.macosx-11.3-arm64/wheel
Finished executing setuptoolsBuildPhase
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed octoprint-1.11.2-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/build/nix-build-python3.13-OctoPrint-1.11.2.drv-10015-1994415618/ in /nix/store/vzxy8m8zrfcxrbqvbq78gfpilljrkjnn-python3.13-OctoPrint-1.11.2...
patching script interpreter paths in /nix/store/vzxy8m8zrfcxrbqvbq78gfpilljrkjnn-python3.13-OctoPrint-1.11.2
stripping (with command strip and flags -S) in  /nix/store/vzxy8m8zrfcxrbqvbq78gfpilljrkjnn-python3.13-OctoPrint-1.11.2/lib /nix/store/vzxy8m8zrfcxrbqvbq78gfpilljrkjnn-python3.13-OctoPrint-1.11.2/bin</pre>

python312Packages.simplesqlite
<pre>collecting ...
collecting 15 items
collecting 302 items
collecting 536 items
collected 1693 items

test/test_convertor.py .....................                             [  1%]
test/test_error.py ..                                                    [  1%]
test/test_from_file.py s                                                 [  1%]
test/test_func.py ......................                                 [  2%]
test/test_logger.py ....                                                 [  2%]
test/test_orm.py .                                                       [  3%]
test/test_pandas.py ss                                                   [  3%]
test/test_query.py ..................................................... [  6%]
........................................................................ [ 10%]
........................................................................ [ 14%]
............................................                             [ 17%]
test/test_sanitizer.py ...............................                   [ 19%]
test/test_simplesqlite.py .............................................. [ 21%]
.................................................</pre>
