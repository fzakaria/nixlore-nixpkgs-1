From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: power-profiles-daemon
Date: Mon, 16 Jun 2025 21:00:51 +0000
Message-ID: <417341.c2978128600@nixpkgs.nixlore.dev>
In-Reply-To: <417341@nixpkgs.nixlore.dev>
References: <417341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417341#issuecomment-2978128600
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
FAIL: test_amd_pstate_min_freq (__main__.Tests.test_amd_pstate_min_freq)
AMD P-State driver min freq support
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/build/../tests/integration_test.py", line 1299, in test_amd_pstate_min_freq
    self.start_daemon()
  File "/build/source/build/../tests/integration_test.py", line 218, in start_daemon
    self.assert_eventually(
  File "/build/source/build/../tests/integration_test.py", line 445, in assert_eventually
    self.fail(message() if message else f"timed out waiting for {condition}")
AssertionError: daemon did not start in 5 seconds: proxy is <Gio.DBusProxy object at 0x7ffff52ae380 (GDBusProxy at 0xc8fd80)> and owner None
```
This is the error from `nix log`
