From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] digikam: modernize, update, and use Qt 6; libsForQt5.libqtav: drop
Date: Tue, 23 Jul 2024 19:13:11 +0000
Message-ID: <329470.rc1688582496@nixpkgs.nixlore.dev>
In-Reply-To: <329470.rc1688535519@nixpkgs.nixlore.dev>
References: <329470@nixpkgs.nixlore.dev> <329470.rc1688535519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329470#discussion_r1688582496
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
> @@ -1,149 +1,213 @@
> [...]
> +
> +      qt6Packages.qtbase
> +      qt6Packages.qtnetworkauth
> +      qt6Packages.qtscxml
> +      qt6Packages.qtsvg
> +      qt6Packages.qtwebengine
> +      qt6Packages.qt5compat
> +      qt6Packages.qtmultimedia

Fair enough. Overrides are already a bit awkward in the `pkgs/by-name` world where you don’t have scopes, but that’s a good enough reason for me. I’ll change it.
