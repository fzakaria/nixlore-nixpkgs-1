From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Intel VTune
Date: Sun, 28 Jul 2024 23:35:09 +0000
Message-ID: <307132.rc1694359637@nixpkgs.nixlore.dev>
In-Reply-To: <307132.patch.e85bff2164b9@nixpkgs.nixlore.dev>
References: <307132@nixpkgs.nixlore.dev> <307132.patch.e85bff2164b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307132#discussion_r1694359637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-oneapi-vtune/package.nix b/pkgs/by-name/in/intel-oneapi-vtune/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +  wrapGAppsHook3,
> +  xorg,
> +}:
> +
> +stdenv.mkDerivation (
> +  finalAttrs:
> +  let
> +    version_majmin = builtins.head (builtins.match "([0-9]+\.[0-9]+)\.[0-9]+" finalAttrs.version);

same here
