From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimiv-qt
Date: Wed, 10 Jul 2024 08:43:12 +0000
Message-ID: <326048.c2219915926@nixpkgs.nixlore.dev>
In-Reply-To: <326048@nixpkgs.nixlore.dev>
References: <326048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326048#issuecomment-2219915926
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#325893 fixes the segfault. The resulting binary runs fine, but the build log shows this:
```
NO TESTS RAN
Exception ignored in atexit callback: <function shutdown at 0x7ffff6f10f40>
Traceback (most recent call last):
  File "/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/python3.12/logging/__init__.py", line 2263, in shutdown
    if getattr(h, 'flushOnClose', True):
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
RuntimeError: wrapped C/C++ object of type StatusbarLogHandler has been deleted
Finished executing setuptoolsCheckPhase
```
