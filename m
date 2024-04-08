From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: 3.11.8 -> 3.11.9
Date: Mon, 08 Apr 2024 13:26:34 +0000
Message-ID: <301257.c2042757531@nixpkgs.nixlore.dev>
In-Reply-To: <301257@nixpkgs.nixlore.dev>
References: <301257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301257#issuecomment-2042757531
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on aarch64-darwin
```
error: build of '/nix/store/0m50yz25bfg24pc858b52ad6mj8l7irz-python3-3.11.9-virtualenv-links.drv' on 'ssh-ng://natsukium@mikumi' failed: builder for '/nix/store/0m50y…
       last 6 log lines:
       > usage: virtualenv [--version] [--with-traceback] [-v | -q] [--read-only-app-data] [--app-data APP_DATA] [--reset-app-data] [--upgrade-embed-wheels] [--discov…
       >                   [--creator {builtin,cpython3-posix,venv}] [--seeder {app-data,pip}] [--no-seed] [--activators comma_sep_list] [--clear] [--no-vcs-ignore] […
       >                   [--extra-search-dir d [d ...]] [--pip version] [--setuptools version] [--wheel version] [--no-pip] [--no-setuptools] [--no-wheel] [--no-per…
       >                   dest
       > virtualenv: error: argument dest: the destination . is not write-able at /nix/store
       > SystemExit: 2
       For full logs, run 'nix log /nix/store/0m50yz25bfg24pc858b52ad6mj8l7irz-python3-3.11.9-virtualenv-links.drv'.
```
