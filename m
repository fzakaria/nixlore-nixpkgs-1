From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyzbar: don't propagate library with dev dependencies
Date: Sun, 31 Mar 2024 14:41:44 +0000
Message-ID: <298681.c2028777389@nixpkgs.nixlore.dev>
In-Reply-To: <298681@nixpkgs.nixlore.dev>
References: <298681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298681#issuecomment-2028777389
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 298681` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

23 packages built:

- gnome-frog
- healthchecks
- home-assistant-component-tests.devolo_home_network
- home-assistant-component-tests.fritz
- home-assistant-component-tests.fritzbox_callmonitor
- home-assistant-component-tests.unifi
- paperless-ngx
- python311Packages.aiounifi
- python311Packages.aiounifi.dist
- python311Packages.devolo-plc-api
- python311Packages.devolo-plc-api.dist
- python311Packages.pyzbar
- python311Packages.pyzbar.dist
- python311Packages.segno
- python311Packages.segno.dist
- python312Packages.aiounifi
- python312Packages.aiounifi.dist
- python312Packages.devolo-plc-api
- python312Packages.devolo-plc-api.dist
- python312Packages.pyzbar
- python312Packages.pyzbar.dist
- python312Packages.segno
- python312Packages.segno.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

gnome-frog:

got build log for '/nix/store/ghrf53c29ppzyvjp9qpf25m75brawcyp-gnome-frog-1.4.2' from 'daemon'
When evaluating attribute ‘gnome-frog’:
warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/applications/misc/gnome-frog/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
warning: unused-argument
Unused argument: `gtk4`.
Near pkgs/applications/misc/gnome-frog/default.nix:6:3:
```
  |
6 | , gtk4
  |   ^
```
python311Packages.aiounifi.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

python311Packages.aiounifi:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

python312Packages.aiounifi.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

python312Packages.aiounifi:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.
