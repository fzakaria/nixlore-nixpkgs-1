From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel: fix update script
Date: Mon, 16 Jun 2025 04:44:33 +0000
Message-ID: <416942.rc2149033355@nixpkgs.nixlore.dev>
In-Reply-To: <416942.patch.4d81e28f3ac5@nixpkgs.nixlore.dev>
References: <416942@nixpkgs.nixlore.dev> <416942.patch.4d81e28f3ac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416942#discussion_r2149033355
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
> @@ -11,26 +11,23 @@
> [...]
> +  nix-update-script,
>    includeLSP ? true,
>    includeForge ? true,
>  }:
>  rustPlatform.buildRustPackage {
>    pname = "steel";
> -  version = "0.6.0-unstable-2025-04-17";
> +  version = "0-unstable-2025-06-15";

Its version comes from here: https://github.com/mattwparas/steel/blob/master/Cargo.toml#L14. Not sure if `unstableGitUpdater` can preserve it for you.
