From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prismlauncher: 8.3 -> 8.4; refactor
Date: Sun, 23 Jun 2024 03:23:06 +0000
Message-ID: <321851.rc1649877064@nixpkgs.nixlore.dev>
In-Reply-To: <321851.patch.94ad1c37a84a@nixpkgs.nixlore.dev>
References: <321851@nixpkgs.nixlore.dev> <321851.patch.94ad1c37a84a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321851#discussion_r1649877064
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
> @@ -4,12 +4,11 @@
> [...]
> -, Cocoa
> +, darwin
>  , ninja
>  , jdk17
>  , zlib
> -, qtbase
> -, quazip
> +, kdePackages

Can this be changed to qt5 or qt6?
