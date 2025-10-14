From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 0-unstable-2025-01-28
Date: Tue, 14 Oct 2025 18:50:12 +0000
Message-ID: <377643.rc2430126094@nixpkgs.nixlore.dev>
In-Reply-To: <377643.rc2423121070@nixpkgs.nixlore.dev>
References: <377643@nixpkgs.nixlore.dev> <377643.rc2423121070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377643#discussion_r2430126094
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmms/package.nix b/pkgs/by-name/lm/lmms/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +}:
> +
> +let
> +  winePackage = if lib.isDerivation wineWowPackages then wineWowPackages else wineWowPackages.minimal;
> +in
> +stdenv.mkDerivation {
> +  pname = "lmms";
> +  version = "0-unstable-2025-01-28";

Unstable is versioned as date and last release tag. So yes, `1.2.2-unstable-...` is the way
