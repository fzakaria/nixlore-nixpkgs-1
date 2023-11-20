From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pdm
Date: Mon, 20 Nov 2023 10:23:50 +0000
Message-ID: <268683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268683
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *pdm*

### Build log
```
❯ nix-shell -p pdm
this derivation will be built:
  /nix/store/3aqyx84zrrbaxg73vsqqb81b839lcgcm-pdm-2.9.3.drv
building '/nix/store/3aqyx84zrrbaxg73vsqqb81b839lcgcm-pdm-2.9.3.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
unpacking sources
unpacking source archive /nix/store/sywj3rqw6z2h0l1y6pwf7w53jn667ci0-pdm-2.9.3.tar.gz
source root is pdm-2.9.3
setting SOURCE_DATE_EPOCH to timestamp 1695633786 of file pdm-2.9.3/pyproject.toml
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
Executing pypaBuildPhase
Setting PDM_BUILD_SCM_VERSION to 2.9.3
Creating a wheel...
* Getting build dependencies for wheel...
* Building wheel...
 - Adding .pdm-build/pdm-2.9.3.dist-info/METADATA -> pdm-2.9.3.dist-info/METADATA
 - Adding .pdm-build/pdm-2.9.3.dist-info/WHEEL -> pdm-2.9.3.dist-info/WHEEL
 - Adding .pdm-build/pdm-2.9.3.dist-info/entry_points.txt -> pdm-2.9.3.dist-info/entry_points.txt
 - Adding .pdm-build/pdm-2.9.3.dist-info/licenses/LICENSE -> pdm-2.9.3.dist-info/licenses/LICENSE
 - Adding src/pdm/__main__.py -> pdm/__main__.py
 - Adding src/pdm/__version__.py -> pdm/__version__.py
 - Adding src/pdm/_types.py -> pdm/_types.py
 - Adding src/pdm/builders/__init__.py -> pdm/builders/__init__.py
 - Adding src/pdm/builders/base.py -> pdm/builders/base.py
 - Adding src/pdm/builders/editable.py -> pdm/builders/editable.py
 - Adding src/pdm/builders/sdist.py -> pdm/builders/sdist.py
 - Adding src/pdm/builders/wheel.py -> pdm/builders/wheel.py
 - Adding src/pdm/cli/__init__.py -> pdm/cli/__init__.py
 - Adding src/pdm/cli/actions.py -> pdm/cli/actions.py
 - Adding src/pdm/cli/commands/__init__.py -> pdm/cli/commands/__init__.py
 - Adding src/pdm/cli/commands/add.py -> pdm/cli/commands/add.py
 - Adding src/pdm/cli/commands/base.py -> pdm/cli/commands/base.py
 - Adding src/pdm/cli/commands/build.py -> pdm/cli/commands/build.py
 - Adding src/pdm/cli/commands/cache.py -> pdm/cli/commands/cache.py
 - Adding src/pdm/cli/commands/completion.py -> pdm/cli/commands/completion.py
 - Adding src/pdm/cli/commands/config.py -> pdm/cli/commands/config.py
 - Adding src/pdm/cli/commands/export.py -> pdm/cli/commands/export.py
 - Adding src/pdm/cli/commands/fix/__init__.py -> pdm/cli/commands/fix/__init__.py
 - Adding src/pdm/cli/commands/fix/fixers.py -> pdm/cli/commands/fix/fixers.py
 - Adding src/pdm/cli/commands/import_cmd.py -> pdm/cli/commands/import_cmd.py
 - Adding src/pdm/cli/commands/info.py -> pdm/cli/commands/info.py
 - Adding src/pdm/cli/commands/init.py -> pdm/cli/commands/init.py
 - Adding src/pdm/cli/commands/install.py -> pdm/cli/commands/install.py
 - Adding src/pdm/cli/commands/list.py -> pdm/cli/commands/list.py
 - Adding src/pdm/cli/commands/lock.py -> pdm/cli/commands/lock.py
 - Adding src/pdm/cli/commands/publish/__init__.py -> pdm/cli/commands/publish/__init__.py
 - Adding src/pdm/cli/commands/publish/package.py -> pdm/cli/commands/publish/package.py
 - Adding src/pdm/cli/commands/publish/repository.py -> pdm/cli/commands/publish/repository.py
 - Adding src/pdm/cli/commands/remove.py -> pdm/cli/commands/remove.py
 - Adding src/pdm/cli/commands/run.py -> pdm/cli/commands/run.py
 - Adding src/pdm/cli/commands/search.py -> pdm/cli/commands/search.py
 - Adding src/pdm/cli/commands/self_cmd.py -> pdm/cli/commands/self_cmd.py
 - Adding src/pdm/cli/commands/show.py -> pdm/cli/commands/show.py
 - Adding src/pdm/cli/commands/sync.py -> pdm/cli/commands/sync.py
 - Adding src/pdm/cli/commands/update.py -> pdm/cli/commands/update.py
 - Adding src/pdm/cli/commands/use.py -> pdm/cli/commands/use.py
 - Adding src/pdm/cli/commands/venv/__init__.py -> pdm/cli/commands/venv/__init__.py
 - Adding src/pdm/cli/commands/venv/activate.py -> pdm/cli/commands/venv/activate.py
 - Adding src/pdm/cli/commands/venv/backends.py -> pdm/cli/commands/venv/backends.py
 - Adding src/pdm/cli/commands/venv/create.py -> pdm/cli/commands/venv/create.py
 - Adding src/pdm/cli/commands/venv/list.py -> pdm/cli/commands/venv/list.py
 - Adding src/pdm/cli/commands/venv/purge.py -> pdm/cli/commands/venv/purge.py
 - Adding src/pdm/cli/commands/venv/remove.py -> pdm/cli/commands/venv/remove.py
 - Adding src/pdm/cli/commands/venv/utils.py -> pdm/cli/commands/venv/utils.py
 - Adding src/pdm/cli/completions/__init__.py -> pdm/cli/completions/__init__.py
 - Adding src/pdm/cli/completions/pdm.bash -> pdm/cli/completions/pdm.bash
 - Adding src/pdm/cli/completions/pdm.fish -> pdm/cli/completions/pdm.fish
 - Adding src/pdm/cli/completions/pdm.ps1 -> pdm/cli/completions/pdm.ps1
 - Adding src/pdm/cli/completions/pdm.zsh -> pdm/cli/completions/pdm.zsh
 - Adding src/pdm/cli/filters.py -> pdm/cli/filters.py
 - Adding src/pdm/cli/hooks.py -> pdm/cli/hooks.py
 - Adding src/pdm/cli/options.py -> pdm/cli/options.py
 - Adding src/pdm/cli/templates/__init__.py -> pdm/cli/templates/__init__.py
 - Adding src/pdm/cli/templates/default/.gitignore -> pdm/cli/templates/default/.gitignore
 - Adding src/pdm/cli/templates/default/README.md -> pdm/cli/templates/default/README.md
 - Adding src/pdm/cli/templates/default/__init__.py -> pdm/cli/templates/default/__init__.py
 - Adding src/pdm/cli/templates/default/pyproject.toml -> pdm/cli/templates/default/pyproject.toml
 - Adding src/pdm/cli/templates/default/src/example_package/__init__.py -> pdm/cli/templates/default/src/example_package/__init__.py
 - Adding src/pdm/cli/templates/default/tests/__init__.py -> pdm/cli/templates/default/tests/__init__.py
 - Adding src/pdm/cli/utils.py -> pdm/cli/utils.py
 - Adding src/pdm/compat.py -> pdm/compat.py
 - Adding src/pdm/core.py -> pdm/core.py
 - Adding src/pdm/environments/__init__.py -> pdm/environments/__init__.py
 - Adding src/pdm/environments/base.py -> pdm/environments/base.py
 - Adding src/pdm/environments/local.py -> pdm/environments/local.py
 - Adding src/pdm/environments/python.py -> pdm/environments/python.py
 - Adding src/pdm/exceptions.py -> pdm/exceptions.py
 - Adding src/pdm/formats/__init__.py -> pdm/formats/__init__.py
 - Adding src/pdm/formats/base.py -> pdm/formats/base.py
 - Adding src/pdm/formats/flit.py -> pdm/formats/flit.py
 - Adding src/pdm/formats/pipfile.py -> pdm/formats/pipfile.py
 - Adding src/pdm/formats/poetry.py -> pdm/formats/poetry.py
 - Adding src/pdm/formats/requirements.py -> pdm/formats/requirements.py
 - Adding src/pdm/formats/setup_py.py -> pdm/formats/setup_py.py
 - Adding src/pdm/installers/__init__.py -> pdm/installers/__init__.py
 - Adding src/pdm/installers/core.py -> pdm/installers/core.py
 - Adding src/pdm/installers/installers.py -> pdm/installers/installers.py
 - Adding src/pdm/installers/manager.py -> pdm/installers/manager.py
 - Adding src/pdm/installers/packages.py -> pdm/installers/packages.py
 - Adding src/pdm/installers/synchronizers.py -> pdm/installers/synchronizers.py
 - Adding src/pdm/installers/uninstallers.py -> pdm/installers/uninstallers.py
 - Adding src/pdm/models/VERSION -> pdm/models/VERSION
 - Adding src/pdm/models/__init__.py -> pdm/models/__init__.py
 - Adding src/pdm/models/auth.py -> pdm/models/auth.py
 - Adding src/pdm/models/backends.py -> pdm/models/backends.py
 - Adding src/pdm/models/caches.py -> pdm/models/caches.py
 - Adding src/pdm/models/candidates.py -> pdm/models/candidates.py
 - Adding src/pdm/models/environment.py -> pdm/models/environment.py
 - Adding src/pdm/models/in_process/__init__.py -> pdm/models/in_process/__init__.py
 - Adding src/pdm/models/in_process/get_abi_tag.py -> pdm/models/in_process/get_abi_tag.py
 - Adding src/pdm/models/in_process/parse_setup.py -> pdm/models/in_process/parse_setup.py
 - Adding src/pdm/models/in_process/pep508.py -> pdm/models/in_process/pep508.py
 - Adding src/pdm/models/in_process/sysconfig_get_paths.py -> pdm/models/in_process/sysconfig_get_paths.py
 - Adding src/pdm/models/markers.py -> pdm/models/markers.py
 - Adding src/pdm/models/project_info.py -> pdm/models/project_info.py
 - Adding src/pdm/models/python.py -> pdm/models/python.py
 - Adding src/pdm/models/python_max_versions.json -> pdm/models/python_max_versions.json
 - Adding src/pdm/models/repositories.py -> pdm/models/repositories.py
 - Adding src/pdm/models/requirements.py -> pdm/models/requirements.py
 - Adding src/pdm/models/search.py -> pdm/models/search.py
 - Adding src/pdm/models/session.py -> pdm/models/session.py
 - Adding src/pdm/models/setup.py -> pdm/models/setup.py
 - Adding src/pdm/models/specifiers.py -> pdm/models/specifiers.py
 - Adding src/pdm/models/venv.py -> pdm/models/venv.py
 - Adding src/pdm/models/versions.py -> pdm/models/versions.py
 - Adding src/pdm/models/working_set.py -> pdm/models/working_set.py
 - Adding src/pdm/pep582/__init__.py -> pdm/pep582/__init__.py
 - Adding src/pdm/pep582/sitecustomize.py -> pdm/pep582/sitecustomize.py
 - Adding src/pdm/project/__init__.py -> pdm/project/__init__.py
 - Adding src/pdm/project/config.py -> pdm/project/config.py
 - Adding src/pdm/project/core.py -> pdm/project/core.py
 - Adding src/pdm/project/lockfile.py -> pdm/project/lockfile.py
 - Adding src/pdm/project/project_file.py -> pdm/project/project_file.py
 - Adding src/pdm/project/toml_file.py -> pdm/project/toml_file.py
 - Adding src/pdm/py.typed -> pdm/py.typed
 - Adding src/pdm/pytest.py -> pdm/pytest.py
 - Adding src/pdm/resolver/__init__.py -> pdm/resolver/__init__.py
 - Adding src/pdm/resolver/core.py -> pdm/resolver/core.py
 - Adding src/pdm/resolver/providers.py -> pdm/resolver/providers.py
 - Adding src/pdm/resolver/python.py -> pdm/resolver/python.py
 - Adding src/pdm/resolver/reporters.py -> pdm/resolver/reporters.py
 - Adding src/pdm/signals.py -> pdm/signals.py
 - Adding src/pdm/termui.py -> pdm/termui.py
 - Adding src/pdm/utils.py -> pdm/utils.py
 - Adding pdm-2.9.3.dist-info/RECORD -> pdm-2.9.3.dist-info/RECORD
Successfully built pdm-2.9.3-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
installing
Executing pypaInstallPhase
Successfully installed pdm-2.9.3-py3-none-any.whl
Finished executing pypaInstallPhase
pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
post-installation fixup
checking for references to /private/tmp/nix-build-pdm-2.9.3.drv-0/ in /nix/store/ddc3zp9wvnf4hgalqicf4gr58j1zqw8n-pdm-2.9.3...
patching script interpreter paths in /nix/store/ddc3zp9wvnf4hgalqicf4gr58j1zqw8n-pdm-2.9.3
stripping (with command strip and flags -S) in  /nix/store/ddc3zp9wvnf4hgalqicf4gr58j1zqw8n-pdm-2.9.3/lib /nix/store/ddc3zp9wvnf4hgalqicf4gr58j1zqw8n-pdm-2.9.3/bin
checking for references to /private/tmp/nix-build-pdm-2.9.3.drv-0/ in /nix/store/2jlfff74fz7bc0a0znixpqqf2sgbnz76-pdm-2.9.3-dist...
patching script interpreter paths in /nix/store/2jlfff74fz7bc0a0znixpqqf2sgbnz76-pdm-2.9.3-dist
Rewriting #!/nix/store/g5cm6iik6p4k39cj9k7a6sg2p09hl7wf-python3-3.10.12/bin/python3.10 to #!/nix/store/g5cm6iik6p4k39cj9k7a6sg2p09hl7wf-python3-3.10.12
wrapping `/nix/store/ddc3zp9wvnf4hgalqicf4gr58j1zqw8n-pdm-2.9.3/bin/pdm'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
no Makefile or custom installCheckPhase, doing nothing
pythonCatchConflictsPhase
/nix/store/q2zpnf017gccs9w9mb0ikdqhkf0k5v82-catch_conflicts.py:1: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
  import pkg_resources
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
pytestXdistHook
pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform darwin -- Python 3.10.12, pytest-7.4.0, pluggy-1.2.0
rootdir: /private/tmp/nix-build-pdm-2.9.3.drv-0/pdm-2.9.3
configfile: pyproject.toml
testpaths: tests/
plugins: mock-3.11.1, rerunfailures-12.0, xdist-3.3.1, httpserver-1.0.7
8 workers [683 items]  m
........................................................................ [ 10%]
........................................................................ [ 20%]
........................................................................ [ 31%]
........................................................................ [ 42%]
........................................................................ [ 52%]
........................................................................ [ 63%]
.........................................x.............................. [ 73%]
........................................................................ [ 84%]
........................................................................ [ 94%]
................F..................                                      [100%]
=================================== FAILURES ===================================
_____________________ test_build_with_no_isolation[False] ______________________
[gw5] darwin -- Python 3.10.12 /nix/store/g5cm6iik6p4k39cj9k7a6sg2p09hl7wf-python3-3.10.12/bin/python3.10

fixture_project = <function fixture_project.<locals>.func at 0x1110e1900>
pdm = <function pdm.<locals>.caller at 0x1110e2290>, isolated = False

    @pytest.mark.usefixtures("local_finder")
    @pytest.mark.parametrize("isolated", (True, False))
    def test_build_with_no_isolation(fixture_project, pdm, isolated):
        project = fixture_project("demo-failure")
        project.pyproject.set_data({"project": {"name": "demo", "version": "0.1.0"}})
        project.pyproject.write()
        pdm(["add", "first"], obj=project)
        args = ["build"]
        if not isolated:
            args.append("--no-isolation")
        result = pdm(args, obj=project)
>       assert result.exit_code == int(isolated)
E       AssertionError: assert 1 == 0
E        +  where 1 = RunResult(exit_code=1, stdout='Building sdist...\n', stderr='See /private/tmp/nix-build-pdm-2.9.3.drv-0/pdm-build-5cks... <module>\nModuleNotFoundError: No module named \'first\'\nAdd \'-v\' to see the detailed traceback\n', exception=None).exit_code
E        +  and   0 = int(False)

tests/cli/test_build.py:157: AssertionError
---------------------------- Captured stdout setup -----------------------------
Changes are written to pyproject.toml.
----------------------------- Captured stdout call -----------------------------
Changes are written to pyproject.toml.
------------------------------ Captured log call -------------------------------
INFO     pdm.termui:reporters.py:21 ======== Start resolving requirements ========
INFO     pdm.termui:reporters.py:37   first
INFO     pdm.termui:reporters.py:37   python
INFO     pdm.termui:reporters.py:72   Adding requirement first
DEBUG    unearth.collector:collector.py:117 Collecting links from https://pypi.org/simple/first/
DEBUG    unearth.auth:auth.py:197 Found index url https://pypi.org/simple
WARNING  urllib3.connectionpool:connectionpool.py:823 Retrying (Retry(total=4, connect=None, read=None, redirect=None, status=None)) after connection broken by 'SSLError(SSLCertVerificationError(1, '[SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: self-signed certificate in certificate chain (_ssl.c:1007)'))': /simple/first/
WARNING  urllib3.connectionpool:connectionpool.py:823 Retrying (Retry(total=3, connect=None, read=None, redirect=None, status=None)) after connection broken by 'SSLError(SSLCertVerificationError(1, '[SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: self-signed certificate in certificate chain (_ssl.c:1007)'))': /simple/first/
WARNING  urllib3.connectionpool:connectionpool.py:823 Retrying (Retry(total=2, connect=None, read=None, redirect=None, status=None)) after connection broken by 'SSLError(SSLCertVerificationError(1, '[SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: self-signed certificate in certificate chain (_ssl.c:1007)'))': /simple/first/
WARNING  urllib3.connectionpool:connectionpool.py:823 Retrying (Retry(total=1, connect=None, read=None, redirect=None, status=None)) after connection broken by 'SSLError(SSLCertVerificationError(1, '[SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: self-signed certificate in certificate chain (_ssl.c:1007)'))': /simple/first/
WARNING  urllib3.connectionpool:connectionpool.py:823 Retrying (Retry(total=0, connect=None, read=None, redirect=None, status=None)) after connection broken by 'SSLError(SSLCertVerificationError(1, '[SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: self-signed certificate in certificate chain (_ssl.c:1007)'))': /simple/first/
ERROR    pdm.termui:termui.py:242 Error occurs
Traceback (most recent call last):
  File "/nix/store/y7znf4d99frg8hx6izpqqx3pd9nm6vfw-python3.10-urllib3-1.26.16/lib/python3.10/site-packages/urllib3/connectionpool.py", line 714, in urlopen
    httplib_response = self._make_request(
  File "/nix/store/y7znf4d99frg8hx6izpqqx3pd9nm6vfw-python3.10-urllib3-1.26.16/lib/python3.10/site-packages/urllib3/connectionpool.py", line 403, in _make_request
    self._validate_conn(conn)
  File "/nix/store/y7znf4d99frg8hx6izpqqx3pd9nm6vfw-python3.10-urllib3-1.26.16/lib/python3.10/site-packages/urllib3/connectionpool.py", line 1053, in _validate_conn
    conn.connect()
  File "/nix/store/y7znf4d99frg8hx6izpqqx3pd9nm6vfw-python3.10-urllib3-1.26.16/lib/python3.10/site-packages/urllib3/connection.py", line 419, in connect
    self.sock = ssl_wrap_socket(
  File "/nix/store/y7znf4d99frg8hx6izpqqx3pd9nm6vfw-python3.10-urllib3-1.26.16/lib/python3.10/site-packages/urllib3/util/ssl_.py", line 449, in ssl_wrap_socket
    ssl_sock = _ssl_wrap_socket_impl(
  File "/nix/store/y7znf4d99frg8hx6izpqqx3pd9nm6vfw-python3.10-urllib3-1.26.16/lib/python3.10/site-packages/urllib3/util/ssl_.py", line 493, in _ssl_wrap_socket_impl
    return ssl_context.wrap_socket(sock, server_hostname=server_hostname)
  File "/nix/store/g5cm6iik6p4k39cj9k7a6sg2p09hl7wf-python3-3.10.12/lib/python3.10/ssl.py", line 513, in wrap_socket
    return self.sslsocket_class._create(
  File "/nix/store/g5cm6iik6p4k39cj9k7a6sg2p09hl7wf-python3-3.10.12/lib/python3.10/ssl.py", line 1071, in _create
    self.do_handshake()
  File "/nix/store/g5cm6iik6p4k39cj9k7a6sg2p09hl7wf-python3-3.10.12/lib/python3.10/ssl.py", line 1342, in do_handshake
    self._sslobj.do_handshake()
ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: self-signed certificate in certificate chain (_ssl.c:1007)

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/3xr5z3pmgslhcqk5b89vladnkm67xg35-python3.10-requests-2.31.0/lib/python3.10/site-packages/requests/adapters.py", line 486, in send
    resp = conn.urlopen(
  File "/nix/store/y7znf4d99frg8hx6izpqqx3pd9nm6vfw-python3.10-urllib3-1.26.16/lib/python3.10/site-packages/urllib3/connectionpool.py", line 826, in urlopen
    return self.urlopen(
  File "/nix/store/y7znf4d99frg8hx6izpqqx3pd9nm6vfw-python3.10-urllib3-1.26.16/lib/python3.10/site-packages/urllib3/connectionpool.py", line 826, in urlopen
    return self.urlopen(
  File "/nix/store/y7znf4d99frg8hx6izpqqx3pd9nm6vfw-python3.10-urllib3-1.26.16/lib/python3.10/site-packages/urllib3/connectionpool.py", line 826, in urlopen
    return self.urlopen(
  [Previous line repeated 2 more times]
  File "/nix/store/y7znf4d99frg8hx6izpqqx3pd9nm6vfw-python3.10-urllib3-1.26.16/lib/python3.10/site-packages/urllib3/connectionpool.py", line 798, in urlopen
    retries = retries.increment(
  File "/nix/store/y7znf4d99frg8hx6izpqqx3pd9nm6vfw-python3.10-urllib3-1.26.16/lib/python3.10/site-packages/urllib3/util/retry.py", line 592, in increment
    raise MaxRetryError(_pool, url, error or ResponseError(cause))
urllib3.exceptions.MaxRetryError: HTTPSConnectionPool(host='pypi.org', port=443): Max retries exceeded with url: /simple/first/ (Caused by SSLError(SSLCertVerificationError(1, '[SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: self-signed certificate in certificate chain (_ssl.c:1007)')))

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/ddc3zp9wvnf4hgalqicf4gr58j1zqw8n-pdm-2.9.3/lib/python3.10/site-packages/pdm/termui.py", line 239, in logging
    yield logger
  File "/nix/store/ddc3zp9wvnf4hgalqicf4gr58j1zqw8n-pdm-2.9.3/lib/python3.10/site-packages/pdm/cli/actions.py", line 96, in do_lock
    mapping, dependencies = resolve(
  File "/nix/store/ddc3zp9wvnf4hgalqicf4gr58j1zqw8n-pdm-2.9.3/lib/python3.10/site-packages/pdm/resolver/core.py", line 36, in resolve
    result = resolver.resolve(requirements, max_rounds)
  File "/nix/store/rcjsjz7r4frnjshqq9fdpkahdqkrfwv3-python3.10-resolvelib-1.0.1/lib/python3.10/site-packages/resolvelib/resolvers.py", line 546, in resolve
    state = resolution.resolve(requirements, max_rounds=max_rounds)
  File "/nix/store/rcjsjz7r4frnjshqq9fdpkahdqkrfwv3-python3.10-resolvelib-1.0.1/lib/python3.10/site-packages/resolvelib/resolvers.py", line 397, in resolve
    self._add_to_criteria(self.state.criteria, r, parent=None)
  File "/nix/store/rcjsjz7r4frnjshqq9fdpkahdqkrfwv3-python3.10-resolvelib-1.0.1/lib/python3.10/site-packages/resolvelib/resolvers.py", line 173, in _add_to_criteria
    if not criterion.candidates:
  File "/nix/store/rcjsjz7r4frnjshqq9fdpkahdqkrfwv3-python3.10-resolvelib-1.0.1/lib/python3.10/site-packages/resolvelib/structs.py", line 127, in __bool__
    next(iter(self))
  File "/nix/store/ddc3zp9wvnf4hgalqicf4gr58j1zqw8n-pdm-2.9.3/lib/python3.10/site-packages/pdm/resolver/providers.py", line 270, in matches_gen
    yield from super_find()
  File "/nix/store/ddc3zp9wvnf4hgalqicf4gr58j1zqw8n-pdm-2.9.3/lib/python3.10/site-packages/pdm/resolver/providers.py", line 155, in matches_gen
    candidates = self._find_candidates(reqs[0])
  File "/nix/store/ddc3zp9wvnf4hgalqicf4gr58j1zqw8n-pdm-2.9.3/lib/python3.10/site-packages/pdm/resolver/providers.py", line 134, in _find_candidates
    return self.repository.find_candidates(requirement, requirement.prerelease or self.allow_prereleases)
  File "/nix/store/ddc3zp9wvnf4hgalqicf4gr58j1zqw8n-pdm-2.9.3/lib/python3.10/site-packages/pdm/models/repositories.py", line 154, in find_candidates
    cans = LazySequence(self._find_candidates(requirement))
  File "/nix/store/ddc3zp9wvnf4hgalqicf4gr58j1zqw8n-pdm-2.9.3/lib/python3.10/site-packages/pdm/models/repositories.py", line 396, in _find_candidates
    for c in finder.find_all_packages(requirement.project_name, allow_yanked=requirement.is_pinned)
  File "/nix/store/4qjwjfdvnb608k422p416wbpjd8fkvpk-python3.10-unearth-0.11.0/lib/python3.10/site-packages/unearth/finder.py", line 290, in find_all_packages
    self._find_packages(package_name, allow_yanked), hashes=hashes or {}
  File "/nix/store/4qjwjfdvnb608k422p416wbpjd8fkvpk-python3.10-unearth-0.11.0/lib/python3.10/site-packages/unearth/finder.py", line 270, in _find_packages
    return sorted(all_packages, key=self._sort_key, reverse=True)
  File "/nix/store/4qjwjfdvnb608k422p416wbpjd8fkvpk-python3.10-unearth-0.11.0/lib/python3.10/site-packages/unearth/collector.py", line 135, in collect_links_from_location
    yield from _collect_links_from_index(session, location)
  File "/nix/store/4qjwjfdvnb608k422p416wbpjd8fkvpk-python3.10-unearth-0.11.0/lib/python3.10/site-packages/unearth/collector.py", line 155, in _collect_links_from_index
    page = fetch_page(session, location)
  File "/nix/store/4qjwjfdvnb608k422p416wbpjd8fkvpk-python3.10-unearth-0.11.0/lib/python3.10/site-packages/unearth/collector.py", line 142, in fetch_page
    resp = _get_html_response(session, location)
  File "/nix/store/4qjwjfdvnb608k422p416wbpjd8fkvpk-python3.10-unearth-0.11.0/lib/python3.10/site-packages/unearth/collector.py", line 177, in _get_html_response
    resp = session.get(
  File "/nix/store/3xr5z3pmgslhcqk5b89vladnkm67xg35-python3.10-requests-2.31.0/lib/python3.10/site-packages/requests/sessions.py", line 602, in get
    return self.request("GET", url, **kwargs)
  File "/nix/store/3xr5z3pmgslhcqk5b89vladnkm67xg35-python3.10-requests-2.31.0/lib/python3.10/site-packages/requests/sessions.py", line 589, in request
    resp = self.send(prep, **send_kwargs)
  File "/nix/store/3xr5z3pmgslhcqk5b89vladnkm67xg35-python3.10-requests-2.31.0/lib/python3.10/site-packages/requests/sessions.py", line 703, in send
    r = adapter.send(request, **kwargs)
  File "/nix/store/d780y9gl40jh88qv2xqm7v78skh0a8xr-python3.10-cachecontrol-0.13.1/lib/python3.10/site-packages/cachecontrol/adapter.py", line 76, in send
    resp = super().send(request, stream, timeout, verify, cert, proxies)
  File "/nix/store/3xr5z3pmgslhcqk5b89vladnkm67xg35-python3.10-requests-2.31.0/lib/python3.10/site-packages/requests/adapters.py", line 517, in send
    raise SSLError(e, request=request)
requests.exceptions.SSLError: HTTPSConnectionPool(host='pypi.org', port=443): Max retries exceeded with url: /simple/first/ (Caused by SSLError(SSLCertVerificationError(1, '[SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: self-signed certificate in certificate chain (_ssl.c:1007)')))
INFO     pdm.termui:base.py:188 Preparing isolated env for PEP 517 build...
INFO     pdm.termui:base.py:60 Traceback (most recent call last):
INFO     pdm.termui:base.py:60   File "/nix/store/gy3vyl2h3gm8vnkp7372vjf68l05by0h-python3.10-pyproject-hooks-1.0.0/lib/python3.10/site-packages/pyproject_hooks/_in_process/_in_process.py", line 353, in <module>
INFO     pdm.termui:base.py:60     main()
INFO     pdm.termui:base.py:60   File "/nix/store/gy3vyl2h3gm8vnkp7372vjf68l05by0h-python3.10-pyproject-hooks-1.0.0/lib/python3.10/site-packages/pyproject_hooks/_in_process/_in_process.py", line 335, in main
INFO     pdm.termui:base.py:60     json_out['return_val'] = hook(**hook_input['kwargs'])
INFO     pdm.termui:base.py:60   File "/nix/store/gy3vyl2h3gm8vnkp7372vjf68l05by0h-python3.10-pyproject-hooks-1.0.0/lib/python3.10/site-packages/pyproject_hooks/_in_process/_in_process.py", line 287, in get_requires_for_build_sdist
INFO     pdm.termui:base.py:60     return hook(config_settings)
INFO     pdm.termui:base.py:60   File "/private/tmp/nix-build-pdm-2.9.3.drv-0/pytest-of-_nixbld1/pytest-0/popen-gw5/pdm-test-env0/lib/python3.10/site-packages/setuptools/build_meta.py", line 344, in get_requires_for_build_sdist
INFO     pdm.termui:base.py:60     return self._get_build_requires(config_settings, requirements=[])
INFO     pdm.termui:base.py:60   File "/private/tmp/nix-build-pdm-2.9.3.drv-0/pytest-of-_nixbld1/pytest-0/popen-gw5/pdm-test-env0/lib/python3.10/site-packages/setuptools/build_meta.py", line 323, in _get_build_requires
INFO     pdm.termui:base.py:60     self.run_setup()
INFO     pdm.termui:base.py:60   File "/private/tmp/nix-build-pdm-2.9.3.drv-0/pytest-of-_nixbld1/pytest-0/popen-gw5/pdm-test-env0/lib/python3.10/site-packages/setuptools/build_meta.py", line 487, in run_setup
INFO     pdm.termui:base.py:60     super(_BuildMetaLegacyBackend,
INFO     pdm.termui:base.py:60   File "/private/tmp/nix-build-pdm-2.9.3.drv-0/pytest-of-_nixbld1/pytest-0/popen-gw5/pdm-test-env0/lib/python3.10/site-packages/setuptools/build_meta.py", line 338, in run_setup
INFO     pdm.termui:base.py:60     exec(code, locals())
INFO     pdm.termui:base.py:60   File "<string>", line 3, in <module>
INFO     pdm.termui:base.py:60 ModuleNotFoundError: No module named 'first'
ERROR    pdm.termui:termui.py:242 Error occurs
Traceback (most recent call last):
  File "/nix/store/ddc3zp9wvnf4hgalqicf4gr58j1zqw8n-pdm-2.9.3/lib/python3.10/site-packages/pdm/termui.py", line 239, in logging
    yield logger
  File "/nix/store/ddc3zp9wvnf4hgalqicf4gr58j1zqw8n-pdm-2.9.3/lib/python3.10/site-packages/pdm/cli/commands/build.py", line 56, in do_build
    loc = SdistBuilder(project.root, project.environment).build(dest, config_settings)
  File "/nix/store/ddc3zp9wvnf4hgalqicf4gr58j1zqw8n-pdm-2.9.3/lib/python3.10/site-packages/pdm/builders/sdist.py", line 19, in build
    requires = self._hook.get_requires_for_build_sdist(config_settings)
  File "/nix/store/gy3vyl2h3gm8vnkp7372vjf68l05by0h-python3.10-pyproject-hooks-1.0.0/lib/python3.10/site-packages/pyproject_hooks/_impl.py", line 282, in get_requires_for_build_sdist
    return self._call_hook('get_requires_for_build_sdist', {
  File "/nix/store/gy3vyl2h3gm8vnkp7372vjf68l05by0h-python3.10-pyproject-hooks-1.0.0/lib/python3.10/site-packages/pyproject_hooks/_impl.py", line 311, in _call_hook
    self._subprocess_runner(
  File "/nix/store/ddc3zp9wvnf4hgalqicf4gr58j1zqw8n-pdm-2.9.3/lib/python3.10/site-packages/pdm/builders/base.py", line 260, in subprocess_runner
    return log_subprocessor(cmd, cwd, extra_environ=env)
  File "/nix/store/ddc3zp9wvnf4hgalqicf4gr58j1zqw8n-pdm-2.9.3/lib/python3.10/site-packages/pdm/builders/base.py", line 107, in log_subprocessor
    raise build_error(e) from None
pdm.exceptions.BuildError: Build backend raised error: Module 'first' is missing, please make sure it is specified in the 'build-system.requires' section. If it is not possible, add it to the project and use '--no-isolation' option.
Showing the last 10 lines of the build output:
  File "/private/tmp/nix-build-pdm-2.9.3.drv-0/pytest-of-_nixbld1/pytest-0/popen-gw5/pdm-test-env0/lib/python3.10/site-packages/setuptools/build_meta.py", line 344, in get_requires_for_build_sdist
    return self._get_build_requires(config_settings, requirements=[])
  File "/private/tmp/nix-build-pdm-2.9.3.drv-0/pytest-of-_nixbld1/pytest-0/popen-gw5/pdm-test-env0/lib/python3.10/site-packages/setuptools/build_meta.py", line 323, in _get_build_requires
    self.run_setup()
  File "/private/tmp/nix-build-pdm-2.9.3.drv-0/pytest-of-_nixbld1/pytest-0/popen-gw5/pdm-test-env0/lib/python3.10/site-packages/setuptools/build_meta.py", line 487, in run_setup
    super(_BuildMetaLegacyBackend,
  File "/private/tmp/nix-build-pdm-2.9.3.drv-0/pytest-of-_nixbld1/pytest-0/popen-gw5/pdm-test-env0/lib/python3.10/site-packages/setuptools/build_meta.py", line 338, in run_setup
    exec(code, locals())
  File "<string>", line 3, in <module>
ModuleNotFoundError: No module named 'first'
=========================== short test summary info ============================
XFAIL tests/models/test_candidates.py::test_parse_abnormal_specifiers - packaging 22 no longer supports legacy specifiers
FAILED tests/cli/test_build.py::test_build_with_no_isolation[False] - AssertionError: assert 1 == 0
 +  where 1 = RunResult(exit_code=1, stdout='Building sdist...\n', stderr='See /private/tmp/nix-build-pdm-2.9.3.drv-0/pdm-build-5cks... <module>\nModuleNotFoundError: No module named \'first\'\nAdd \'-v\' to see the detailed traceback\n', exception=None).exit_code
 +  and   0 = int(False)
================== 1 failed, 681 passed, 1 xfailed in 43.60s ===================
/nix/store/zv9jfmqy3lwknq5y3mxhp99r9n50ykjl-stdenv-darwin/setup: line 1605: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/3aqyx84zrrbaxg73vsqqb81b839lcgcm-pdm-2.9.3.drv' failed with exit code 1;
       last 10 log lines:
       >     exec(code, locals())
       >   File "<string>", line 3, in <module>
       > ModuleNotFoundError: No module named 'first'
       > =========================== short test summary info ============================
       > XFAIL tests/models/test_candidates.py::test_parse_abnormal_specifiers - packaging 22 no longer supports legacy specifiers
       > FAILED tests/cli/test_build.py::test_build_with_no_isolation[False] - AssertionError: assert 1 == 0
       >  +  where 1 = RunResult(exit_code=1, stdout='Building sdist...\n', stderr='See /private/tmp/nix-build-pdm-2.9.3.drv-0/pdm-build-5cks... <module>\nModuleNotFoundError: No module named \'first\'\nAdd \'-v\' to see the detailed traceback\n', exception=None).exit_code
       >  +  and   0 = int(False)
       > ================== 1 failed, 681 passed, 1 xfailed in 43.60s ===================
       > /nix/store/zv9jfmqy3lwknq5y3mxhp99r9n50ykjl-stdenv-darwin/setup: line 1605: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/3aqyx84zrrbaxg73vsqqb81b839lcgcm-pdm-2.9.3.drv'.
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@cpcloud

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268683
