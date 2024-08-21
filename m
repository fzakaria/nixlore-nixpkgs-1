From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Wed, 21 Aug 2024 05:39:07 +0000
Message-ID: <335342.rc1724422863@nixpkgs.nixlore.dev>
In-Reply-To: <335342.rc1720860827@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev> <335342.rc1720860827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#discussion_r1724422863
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/attic-client/package.nix b/pkgs/by-name/at/attic-client/package.nix
> @@ -32,6 +33,14 @@ rustPlatform.buildRustPackage {
>      SystemConfiguration
>    ]);
>  
> +  patches = [
> +    # Part of https://github.com/zhaofengli/attic/pull/159

Merged.
