From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otb: fix build for unstable branch
Date: Sat, 01 Mar 2025 15:32:12 +0000
Message-ID: <383071.rc1976438339@nixpkgs.nixlore.dev>
In-Reply-To: <383071.rc1976393431@nixpkgs.nixlore.dev>
References: <383071@nixpkgs.nixlore.dev> <383071.rc1976393431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383071#discussion_r1976438339
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -104,5 +266,9 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://www.orfeo-toolbox.org/";
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [ daspk04 ];
> +    platforms = with lib.platforms; [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

Thanks @GaetanLepage !

I have updated it however I understood this was really optional as this was already approved.
