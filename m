From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.{httpx-auth, httpx-socks}: update
Date: Sun, 11 Feb 2024 23:56:06 +0000
Message-ID: <288046.c1937918720@nixpkgs.nixlore.dev>
In-Reply-To: <288046@nixpkgs.nixlore.dev>
References: <288046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288046#issuecomment-1937918720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 288046` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- python312Packages.httpx-auth
- python312Packages.httpx-auth.dist
- python312Packages.httpx-socks
- python312Packages.httpx-socks.dist

6 packages built:

- python311Packages.httpx-auth
- python311Packages.httpx-auth.dist
- python311Packages.httpx-socks
- python311Packages.httpx-socks.dist
- searxng
- searxng.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python311Packages.httpx-socks.dist:

got build log for '/nix/store/jcmk9nncxxmjrvkl8s6yxdjam431xp79-python3.11-httpx-socks-0.8.1-dist' from 'daemon'
When evaluating attribute ‘python311Packages.httpx-socks.dist’:
warning: unused-argument
Unused argument: `curio`.
Near pkgs/development/python-modules/httpx-socks/default.nix:4:3:
```
  |
4 | , curio
  |   ^
```
warning: unused-argument
Unused argument: `sniffio`.
Near pkgs/development/python-modules/httpx-socks/default.nix:16:3:
```
   |
16 | , sniffio
   |   ^
```
python311Packages.httpx-socks:

got build log for '/nix/store/jwb1d057xg0aa8x9c7lc6r6z4mxc8rbd-python3.11-httpx-socks-0.8.1' from 'daemon'
When evaluating attribute ‘python311Packages.httpx-socks’:
warning: unused-argument
Unused argument: `curio`.
Near pkgs/development/python-modules/httpx-socks/default.nix:4:3:
```
  |
4 | , curio
  |   ^
```
warning: unused-argument
Unused argument: `sniffio`.
Near pkgs/development/python-modules/httpx-socks/default.nix:16:3:
```
   |
16 | , sniffio
   |   ^
```
