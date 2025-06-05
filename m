From: "Gurjaka" <Gurjaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwl: init module
Date: Thu, 05 Jun 2025 17:39:08 +0000
Message-ID: <403978.rc2129529940@nixpkgs.nixlore.dev>
In-Reply-To: <403978.rc2129508061@nixpkgs.nixlore.dev>
References: <403978@nixpkgs.nixlore.dev> <403978.rc2129508061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403978#discussion_r2129529940
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwl/package.nix b/pkgs/by-name/dw/dwl/package.nix
> @@ -102,13 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
>    # required for whitespaces in makeFlags
>    __structuredAttrs = true;
>  
> -  passthru = {
> -    tests.version = testers.testVersion {

I believe that old test just makes sure dwl is starting, and my test makes sure it installs and also takes screenshot of open terminal inside it so is it really necessary to leave there?
