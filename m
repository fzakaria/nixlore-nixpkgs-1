From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmenu: init at 1.2.0
Date: Tue, 02 Apr 2024 20:09:25 +0000
Message-ID: <300096.rc1548548972@nixpkgs.nixlore.dev>
In-Reply-To: <300096.rc1548524215@nixpkgs.nixlore.dev>
References: <300096@nixpkgs.nixlore.dev> <300096.rc1548524215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300096#discussion_r1548548972
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmenu/package.nix b/pkgs/by-name/rm/rmenu/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +, networkmanager
> +, pkg-config
> +, rustPlatform
> +, webkitgtk_4_1
> +, wrapGAppsHook
> +}:
> +rustPlatform.buildRustPackage rec {
> +  version = "1.2.0";

ran hammering, put pname before version and inputs before postInstall, all other aspects are part of rust derivation builder.
