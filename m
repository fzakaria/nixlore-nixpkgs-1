From: "SmolPatches" <SmolPatches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: Sui mainnet 1.46.3 to close #303467
Date: Mon, 28 Apr 2025 19:48:40 +0000
Message-ID: <400417.rc2064418371@nixpkgs.nixlore.dev>
In-Reply-To: <400417.rc2054788597@nixpkgs.nixlore.dev>
References: <400417@nixpkgs.nixlore.dev> <400417.rc2054788597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400417#discussion_r2064418371
X-GitHub-Login: SmolPatches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sui/package.nix b/pkgs/by-name/su/sui/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    {
> +      type ? "mainnet",
> +      version_number,
> +      arch,
> +      vhash,
> +    }:
> +
> +    stdenv.mkDerivation rec {

@awwpotato 
Correct me if I am wrong but even with the current structure, a downstream user can still can override whatever they want(if they choose), since from their perspective they are still getting sent a regular `stdenv derivation`.
