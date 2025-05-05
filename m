From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] istat-menus: `istatmenus` -> `istat-menus`, 7.02.10 -> 7.10.2
Date: Mon, 05 May 2025 14:06:24 +0000
Message-ID: <404378.rc2073519529@nixpkgs.nixlore.dev>
In-Reply-To: <404378.patch.e4c83a9c7e0f@nixpkgs.nixlore.dev>
References: <404378@nixpkgs.nixlore.dev> <404378.patch.e4c83a9c7e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404378#discussion_r2073519529
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/istat-menus/package.nix b/pkgs/by-name/is/istat-menus/package.nix

Also you need change `passthru.updateScript`
from
```sh
update-source-version istatmenus "$version" --file=./pkgs/by-name/is/istatmenus/package.nix
```
to
```sh
update-source-version istat-menus "$version" --file=./pkgs/by-name/is/istat-menus/package.nix
```
