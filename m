From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modrinth-app: 0.7.1 -> 0.8.2
Date: Mon, 02 Sep 2024 15:07:04 +0000
Message-ID: <336494.rc1741048626@nixpkgs.nixlore.dev>
In-Reply-To: <336494.patch.9531d73e83fa@nixpkgs.nixlore.dev>
References: <336494@nixpkgs.nixlore.dev> <336494.patch.9531d73e83fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336494#discussion_r1741048626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
> @@ -128,18 +112,15 @@ rustPlatform.buildRustPackage rec {
> [...]
>      longDescription = ''
>        A unique, open source launcher that allows you to play your favorite mods,
>        and keep them up to date, all in one neat little package
>      '';
>      homepage = "https://modrinth.com";
> -    changelog = "https://github.com/modrinth/theseus/releases/tag/v${version}";
> +    # Upstream didn't make an actual changelog for this release :(
> +    # changelog = "https://github.com/modrinth/code/releases/tag/v${version}";

Then we might as well remove it
