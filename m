From: "SmolPatches" <SmolPatches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: Sui mainnet 1.46.3 to close #303467
Date: Tue, 22 Apr 2025 17:45:54 +0000
Message-ID: <400417.rc2054576812@nixpkgs.nixlore.dev>
In-Reply-To: <400417.rc2054561317@nixpkgs.nixlore.dev>
References: <400417@nixpkgs.nixlore.dev> <400417.rc2054561317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400417#discussion_r2054576812
X-GitHub-Login: SmolPatches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sui/package.nix b/pkgs/by-name/su/sui/package.nix
> @@ -0,0 +1,64 @@
> +# export a function that can build various Linux Sui Versions
> +{
> +  lib,
> +  system ? builtins.currentSystem,

Thanks for the recommendation, this follows the standard I've seen other packages follow as well.
I think this should help with cross compilation too, not 100% sure.
