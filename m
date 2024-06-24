From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prismlauncher: 8.3 -> 8.4; refactor
Date: Mon, 24 Jun 2024 22:52:50 +0000
Message-ID: <321851.rc1651734570@nixpkgs.nixlore.dev>
In-Reply-To: <321851.rc1649877064@nixpkgs.nixlore.dev>
References: <321851@nixpkgs.nixlore.dev> <321851.rc1649877064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321851#discussion_r1651734570
X-GitHub-Login: getchoo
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

> So, can this then be changed to qt6?

is `kdePackages` not qt 6? i'm a bit confused here

> P.S.: can you point me to a specific place where the Qt5 deprecation is discussed? I have some Qt6+5 packages to deal with...

we're tracking this upstream at https://github.com/PrismLauncher/PrismLauncher/issues/2324 with the actual removal in https://github.com/PrismLauncher/PrismLauncher/pull/2174. we dropped support for our qt 5 build here in https://github.com/NixOS/nixpkgs/pull/305556
