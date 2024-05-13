From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ssh-mitm:_3.0.2_=E2=86=92_4.1.1?=
Date: Mon, 13 May 2024 10:48:15 +0000
Message-ID: <308093.c2107250979@nixpkgs.nixlore.dev>
In-Reply-To: <308093@nixpkgs.nixlore.dev>
References: <308093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308093#issuecomment-2107250979
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still seeing this on aarch64-darwin
```
[nix-shell:~/.cache/nixpkgs-review/pr-308093]$ ./results/ssh-mitm/bin/ssh-mitm
Traceback (most recent call last):
  File "/nix/store/5lb165ykdqbz7hkmv8nmkjvg5zvzi39n-ssh-mitm-4.1.1/bin/.ssh-mitm-wrapped", line 6, in <module>
    from sshmitm.cli import main
  File "/nix/store/5lb165ykdqbz7hkmv8nmkjvg5zvzi39n-ssh-mitm-4.1.1/lib/python3.11/site-packages/sshmitm/cli.py", line 48, in <module>
    from sshmitm.moduleparser import ModuleParser
  File "/nix/store/5lb165ykdqbz7hkmv8nmkjvg5zvzi39n-ssh-mitm-4.1.1/lib/python3.11/site-packages/sshmitm/moduleparser.py", line 41, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
