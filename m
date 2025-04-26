From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: switch instances of lib.teams.*.members to the new meta.teams attribute
Date: Sat, 26 Apr 2025 04:52:04 +0000
Message-ID: <400458.rc2061164195@nixpkgs.nixlore.dev>
In-Reply-To: <400458.patch.05580f4b4433@nixpkgs.nixlore.dev>
References: <400458@nixpkgs.nixlore.dev> <400458.patch.05580f4b4433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400458#discussion_r2061164195
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/modular/packaging/everything.nix b/pkgs/tools/package-management/nix/modular/packaging/everything.nix
> @@ -229,6 +230,7 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = nix-cli.meta.homepage;
>      license = nix-cli.meta.license;
>      maintainers = maintainers;
> +    teams = teams;

inherit maintainers teams?
