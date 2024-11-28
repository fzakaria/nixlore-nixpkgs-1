From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taler-exchange: add missing script dependencies
Date: Thu, 28 Nov 2024 15:30:03 +0000
Message-ID: <359602.rc1862390744@nixpkgs.nixlore.dev>
In-Reply-To: <359602.rc1862382480@nixpkgs.nixlore.dev>
References: <359602@nixpkgs.nixlore.dev> <359602.rc1862382480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359602#discussion_r1862390744
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-exchange/package.nix b/pkgs/by-name/ta/taler-exchange/package.nix
> @@ -90,6 +92,13 @@ stdenv.mkDerivation (finalAttrs: {
>      popd
>    '';
>  
> +  postFixup = ''
> +    for file in taler-config taler-exchange-kyc-kycaid-converter.sh taler-unified-setup.sh; do

Don't know how I missed that one, oops 😅
