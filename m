From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: skip broken test for Nix < 2.18
Date: Sat, 21 Jun 2025 09:58:53 +0000
Message-ID: <418572.c2993496543@nixpkgs.nixlore.dev>
In-Reply-To: <418572@nixpkgs.nixlore.dev>
References: <418572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418572#issuecomment-2993496543
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Need to fix format.
> 
> CI passes?

No:
```
> ## run mypy
> Success: no issues found in 15 source files(B
> ## run ruff
> All checks passed!
> ## run ruff format
> Would reformat: /nix/store/fcyjrax10ijn2xs7iz26a9d5vw325jzv-src/tests/test_main.py
> 1 file would be reformatted, 14 files already formatted
```

This is not the Nix file formatting, but Python.

You need to run `ruff format .` inside the directory.
