From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Sat, 30 Aug 2025 03:35:06 +0000
Message-ID: <422562.rc2311763361@nixpkgs.nixlore.dev>
In-Reply-To: <422562.rc2310856433@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev> <422562.rc2310856433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#discussion_r2311763361
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collada-dom/package.nix b/pkgs/by-name/co/collada-dom/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  readline,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "collada-dom";
> +  version = "2.5.1";
> +
> +  __structuredAttrs = true;

`__structuredAttrs` is a recent recommendation for package refactoring, as it will eventually be enabled by default for all derivations. It's good to enable it early and see if anything breaks.
