From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix unbound NIX_LOG_FD in `nix develop`
Date: Mon, 29 Jul 2024 10:17:45 +0000
Message-ID: <330830.c2255545716@nixpkgs.nixlore.dev>
In-Reply-To: <330830@nixpkgs.nixlore.dev>
References: <330830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330830#issuecomment-2255545716
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here, but the origin seems to be different.

```
❯ rm -rf .venv && direnv reload
direnv: loading ~/Code/work/python-project/.envrc
direnv: using flake
direnv: nix-direnv: Renewed cache
Executing venvHook
Creating new venv environment in path: './.venv'
/home/pol/.config/direnv/lib/hm-nix-direnv.sh:1792: "$NIX_LOG_FD": Bad file descriptor
Installing dependencies from lock file

Package operations: 71 installs, 0 updates, 0 removals

  - Installing typing-extensions (4.12.2): Pending...
  - Installing typing-extensions (4.12.2)
  - Installing annotated-types (0.7.0)
  ...
```
