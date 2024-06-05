From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.12.4 -> 1.12.5
Date: Wed, 05 Jun 2024 09:59:44 +0000
Message-ID: <317403.c2149390472@nixpkgs.nixlore.dev>
In-Reply-To: <317403@nixpkgs.nixlore.dev>
References: <317403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317403#issuecomment-2149390472
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 nix-shell maintainers/scripts/update.nix --argstr package basedpyright

Going to be running update for following packages:
 - basedpyright-1.12.5

Press Enter key to continue...

Running update for:
 - basedpyright-1.12.5: UPDATING ...
 - basedpyright-1.12.5: DONE.

Packages updated!

kiike  …/nixpkgs    pkgs/basedpyright $!? 
 nix shell .#basedpyright -L
warning: Git tree '/home/kiike/projects/nixpkgs' is dirty

kiike  …/nixpkgs    pkgs/basedpyright $!? 
 cat << EOF > test.py; basedpyright --version; basedpyright test.py
import sys

if sys.platform == "win32":
    a = "a" + 1
EOF
basedpyright 1.12.5
based on pyright 1.1.366
/home/kiike/projects/nixpkgs/test.py
  /home/kiike/projects/nixpkgs/test.py:4:9 - error: Operator "+" not supported for types "Literal['a']" and "Literal[1]" (reportOperatorIssue)
1 error, 0 warnings, 0 notes
```
