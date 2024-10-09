From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] python313: 3.13.0.rc3 -> 3.13.0
Date: Wed, 09 Oct 2024 19:52:11 +0000
Message-ID: <347580.c2403312994@nixpkgs.nixlore.dev>
In-Reply-To: <347580@nixpkgs.nixlore.dev>
References: <347580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347580#issuecomment-2403312994
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes.

```
❯ ./result/bin/python --version
Python 3.13.0
❯ ll
drwxr-xr-x    - pol  9 oct 21:40 ci
.rw-r--r--  36k pol  9 oct 21:40 CONTRIBUTING.md
.rw-r--r-- 1,1k pol 25 jun 21:21 COPYING
.rw-r--r--  971 pol 25 jun 21:21 default.nix
drwxr-xr-x    - pol  9 oct 21:40 doc
.rw-r--r-- 4,7k pol  9 oct 21:40 flake.nix
drwxr-xr-x    - pol  9 oct 21:40 lib
drwxr-xr-x    - pol  9 oct 21:40 maintainers
drwxr-xr-x    - pol  9 oct 21:40 nixos
drwxr-xr-x    - pol  9 oct 21:40 pkgs
.rw-r--r-- 5,3k pol 25 jun 21:21 README.md
lrwxrwxrwx    - pol  9 oct 21:40 result -> /nix/store/j73qswfvgslfd055xqz2mh683347649c-python3-3.13.0
.rw-r--r--  812 pol  9 oct 21:40 shell.nix
.rw-r--r--  56k pol 13 aoû 14:49 update-git-commits.txt
~/C/N/nixpkgs > release-24.05 ❯
```
