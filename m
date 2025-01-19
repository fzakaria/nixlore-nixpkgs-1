From: "rober-m" <rober-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: Unable to start on amd64
Date: Sun, 19 Jan 2025 19:48:05 +0000
Message-ID: <374645.c2600997345@nixpkgs.nixlore.dev>
In-Reply-To: <374645@nixpkgs.nixlore.dev>
References: <374645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374645#issuecomment-2600997345
X-GitHub-Login: rober-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue, different error for me. Here's mine:
```
2025-01-19T19:44:50.031062+00:00 | proton.vpn.app.gtk.utils.exception_handler:190 | CRITICAL | APP:CRASH | Unexpected error.
Traceback (most recent call last):
  File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/concurrent/futures/_base.py", line 449, in result
    return self.__get_result()
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/concurrent/futures/_base.py", line 401, in __get_result
    raise self._exception
TimeoutError
```
