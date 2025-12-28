From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3altlayout: 0.3 -> 1.1.5
Date: Sun, 28 Dec 2025 19:42:33 +0000
Message-ID: <281959.c3694993577@nixpkgs.nixlore.dev>
In-Reply-To: <281959@nixpkgs.nixlore.dev>
References: <281959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281959#issuecomment-3694993577
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds, but still doesn't run:
```
[nix-shell:~/.cache/nixpkgs-review/pr-281959]$ ./results/i3altlayout-x86_64-linux/bin/i3altlayout
Traceback (most recent call last):
  File "/nix/store/nlahjy79sh2pi52l6nqaaw79cmhk4f9q-i3altlayout-1.1.4/bin/.i3altlayout-wrapped", line 6, in <module>
    from i3altlayout.i3altlayout import cli
ImportError: cannot import name 'cli' from 'i3altlayout.i3altlayout' (/nix/store/nlahjy79sh2pi52l6nqaaw79cmhk4f9q-i3altlayout-1.1.4/lib/python3.13/site-packages/i3altlayout/i3altlayout.py)
```
