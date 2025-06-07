From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Sat, 07 Jun 2025 01:37:35 +0000
Message-ID: <414394.rc2133178041@nixpkgs.nixlore.dev>
In-Reply-To: <414394.rc2131741890@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev> <414394.rc2131741890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#discussion_r2133178041
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/refind/package.nix b/pkgs/by-name/re/refind/package.nix
> @@ -153,6 +153,7 @@ stdenv.mkDerivation rec {
>  
>    passthru.tests = {
>      uefiCdrom = nixosTests.boot.uefiCdrom;
> +    refind = nixosTests.refind;

Done
