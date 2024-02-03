From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jupyter related packages updates 2024-01-20
Date: Sat, 03 Feb 2024 06:29:22 +0000
Message-ID: <282199.c1925163003@nixpkgs.nixlore.dev>
In-Reply-To: <282199@nixpkgs.nixlore.dev>
References: <282199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282199#issuecomment-1925163003
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! It is broken for me
```
building '/nix/store/r31x88sqcn95d38bckszl0kjl218vgy0-python3.11-jupyter-server-2.12.5.drv'...
error: builder for '/nix/store/r31x88sqcn95d38bckszl0kjl218vgy0-python3.11-jupyter-server-2.12.5.drv' failed with exit code 1;
       last 10 log lines:
       > 1.00s teardown tests/auth/test_authorizer.py::test_authorized_requests[False-GET-/api/sessions-None]
       > 1.00s teardown tests/auth/test_authorizer.py::test_authorized_requests[True-POST-/api/kernels-None]
       > 1.00s teardown tests/auth/test_authorizer.py::test_authorized_requests[True-POST-/api/sessions-{"path": "foo", "type": "bar"}]
       > =========================== short test summary info ============================
       > SKIPPED [1] tests/test_terminal.py:161: Not yet working
       > SKIPPED [1] tests/test_terminal.py:198: Not yet working
       > SKIPPED [7] tests/conftest.py:42: Skipping this test because it's marked 'integration_test'. Run integration tests using the `--integration_tests` flag.
       > ERROR tests/auth/test_authorizer.py::test_authorized_requests[False-POST-/api/contents-{"type": "directory"}] - pytest.PytestUnraisableExceptionWarning: Exception ignored in: <socket.sock...
       > ====== 860 passed, 9 skipped, 10 deselected, 1 error in 69.61s (0:01:09) =======
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 1582: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/r31x88sqcn95d38bckszl0kjl218vgy0-python3.11-jupyter-server-2.12.5.drv'.

```
