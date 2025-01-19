From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkly{,-qt5}: init at 0.5.18
Date: Sun, 19 Jan 2025 22:54:16 +0000
Message-ID: <367614.c2601054749@nixpkgs.nixlore.dev>
In-Reply-To: <367614@nixpkgs.nixlore.dev>
References: <367614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367614#issuecomment-2601054749
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi,
~maybe i might be a better idea to move the package to a similar location like kvantum?~
- ~https://github.com/NixOS/nixpkgs/blob/0345a58bc005d76df21d7713e241ed26bfa77a34/pkgs/top-level/qt6-packages.nix#L88~
- ~https://github.com/NixOS/nixpkgs/blob/0345a58bc005d76df21d7713e241ed26bfa77a34/pkgs/top-level/qt5-packages.nix#L254~

~also on another note~
~since users will likely install both the qt5 & qt6 versions of this package, it might be better to soft link `share` like in https://github.com/NixOS/nixpkgs/blob/0345a58bc005d76df21d7713e241ed26bfa77a34/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix#L76~

~as there might be a build failure due to the same files in `share` in both the qt5 & qt6 version~

Update:
just tested this pr with the latest darly version, the above problem does not happen
