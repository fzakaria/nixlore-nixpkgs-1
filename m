From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stalwart-mail: package and configure webadmin
Date: Wed, 28 Aug 2024 11:48:16 +0000
Message-ID: <314820.rc1734534989@nixpkgs.nixlore.dev>
In-Reply-To: <314820.patch.880bd89c4d09@nixpkgs.nixlore.dev>
References: <314820@nixpkgs.nixlore.dev> <314820.patch.880bd89c4d09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314820#discussion_r1734534989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -139,6 +141,7 @@ rustPlatform.buildRustPackage {
>    doCheck = !(stdenv.isLinux && stdenv.isAarch64);
>  
>    passthru = {
> +    inherit webadmin;

We could also move the callPackage to here
