From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-sqv: fix build by updating nettle-sys
Date: Wed, 17 Apr 2024 20:12:46 +0000
Message-ID: <304804.rc1569469025@nixpkgs.nixlore.dev>
In-Reply-To: <304804.patch.b4826e16d996@nixpkgs.nixlore.dev>
References: <304804@nixpkgs.nixlore.dev> <304804.patch.b4826e16d996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304804#discussion_r1569469025
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia-sqv/default.nix b/pkgs/tools/security/sequoia-sqv/default.nix
> @@ -33,6 +34,7 @@ rustPlatform.buildRustPackage rec {
>    cargoBuildFlags = [
>      "--package" "sequoia-sqv"
>    ];
> +

Could you please cleanup this to make the diff smaller?
