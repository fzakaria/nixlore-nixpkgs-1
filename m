From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dbus-next: skip flaky test
Date: Thu, 14 Nov 2024 12:27:20 +0000
Message-ID: <355880.c2476229716@nixpkgs.nixlore.dev>
In-Reply-To: <355880@nixpkgs.nixlore.dev>
References: <355880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355880#issuecomment-2476229716
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 355880`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python311Packages.bless
- python311Packages.bless.dist
- python311Packages.dbus-next
- python311Packages.dbus-next.dist
- python311Packages.qtile
- python311Packages.qtile-extras
- python311Packages.qtile-extras.dist
- python311Packages.qtile.dist

  :white_check_mark: 16 packages built:

- joystickwake
- joystickwake.dist
- moonraker
- pass-secret-service
- pass-secret-service.dist
- python312Packages.bless
- python312Packages.bless.dist
- python312Packages.dbus-next
- python312Packages.dbus-next.dist
- python312Packages.qtile
- python312Packages.qtile-extras
- python312Packages.qtile-extras.dist
- python312Packages.qtile.dist
- sway-assign-cgroups
- thonny
- thonny.dist

More flakiness:
```
       > =========================== short test summary info ============================
       > FAILED test/test_request_name.py::test_name_requests - OSError: [Errno 9] Bad file descriptor
       > ====== 1 failed, 50 passed, 7 skipped, 24 deselected, 6 warnings in 0.68s ======
       > Task was destroyed but it is pending!
       > task: <Task pending name='Task-62' coro=<test_name_requests() running at /build/source/test/test_request_name.py:9>>
       > sys:1: RuntimeWarning: coroutine 'test_name_requests' was never awaited
       > RuntimeWarning: Enable tracemalloc to get the object allocation traceback
       For full logs, run 'nix log /nix/store/hn8j4h6vy3i9wl8hjai24akxvy934mzm-python3.11-dbus-next-0.2.3.drv'.
```
