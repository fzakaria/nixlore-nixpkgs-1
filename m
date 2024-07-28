From: "gmile" <gmile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.apprise: 1.8.0 -> 1.8.1
Date: Sun, 28 Jul 2024 14:33:25 +0000
Message-ID: <330332.c2254540520@nixpkgs.nixlore.dev>
In-Reply-To: <330332@nixpkgs.nixlore.dev>
References: <330332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330332#issuecomment-2254540520
X-GitHub-Login: gmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I am getting an error related to apprise upon updating to latest unstable in my flake:

```
error: builder for '/nix/store/0125rdivg3a3h74chxnsjcp8xq2p4qdb-python3.12-apprise-1.8.1.drv' failed with exit code 1;
       last 10 log lines:
       > SKIPPED [1] test/test_apprise_translations.py:232: Unique Windows test cases
       > SKIPPED [1] test/test_asyncio.py:44: Requires Python 3.0 to 3.6
       > SKIPPED [1] test/test_plugin_fcm.py:905: Requires that cryptography NOT be installed
       > SKIPPED [1] test/test_plugin_growl.py:60: Requires that gntp NOT be installed
       > SKIPPED [1] test/test_plugin_mqtt.py:72: Requires that `paho-mqtt` is NOT installed
       > SKIPPED [1] test/test_plugin_simplepush.py:120: Requires that cryptography NOT be installed
       > SKIPPED [1] test/test_plugin_windows.py:193: Requires win32api, win32con, and win32gui
       > FAILED test/test_plugin_workflows.py::test_plugin_workflows_templating_target_success - assert False
       > ================== 1 failed, 487 passed, 9 skipped in 20.96s ===================
       > /nix/store/5r0df66ikad3xw06azlqvswcvncll8wa-stdenv-linux/setup: line 1641: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/0125rdivg3a3h74chxnsjcp8xq2p4qdb-python3.12-apprise-1.8.1.drv'.
```

P.S.: not sure where else to report it
