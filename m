From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gconf-3.2.6 and ORBit2-2.14.19 after staging-next 2024-12-04 #361878
Date: Sat, 28 Dec 2024 16:34:23 +0000
Message-ID: <367694.c2564375427@nixpkgs.nixlore.dev>
In-Reply-To: <367694@nixpkgs.nixlore.dev>
References: <367694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367694#issuecomment-2564375427
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/eda595acd85d7c8607994d3517a92fcb9211a5cd/pkgs/by-name/ya/yandex-browser/package.nix#L109

and I found it here
```
❯ grep "gnome2.GConf" -r .
./pkgs/applications/window-managers/jwm/jwm-settings-manager.nix:    gnome2.GConf # provides gconftool-2
./pkgs/by-name/el/electron-fiddle/package.nix:      gnome2.GConf
./pkgs/by-name/pl/planetary_annihilation/package.nix:        gnome2.GConf
./pkgs/by-name/ya/yandex-browser/package.nix:    gnome2.GConf
./pkgs/development/tools/unityhub/default.nix:        gnome2.GConf
./pkgs/top-level/all-packages.nix:    gconf = gnome2.GConf;
./pkgs/top-level/all-packages.nix:    gconf = gnome2.GConf;
```
