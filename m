From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_18: 2.18.1 -> 2.18.3
Date: Tue, 12 Mar 2024 20:09:55 +0000
Message-ID: <295399.rc1522053844@nixpkgs.nixlore.dev>
In-Reply-To: <295399.patch.78d91384d5c1@nixpkgs.nixlore.dev>
References: <295399@nixpkgs.nixlore.dev> <295399.patch.78d91384d5c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295399#discussion_r1522053844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -242,12 +242,9 @@ in lib.makeExtensible (self: ({
> [...]
> -    version = "2.18.1";
> -    hash = "sha256-WNmifcTsN9aG1ONkv+l2BC4sHZZxtNKy0keqBHXXQ7w=";
> -    patches = [
> -      patch-rapidcheck-shared
> -      ./patches/2_18/CVE-2024-27297.patch
> -    ];
> +    version = "2.18.3";
> +    rev = "d13707727182d3e3d62d71be45a0aa1321ba2a91";

I think the correct commit is https://github.com/NixOS/nix/commit/44fb1192185cdd03343da7faa08a1c605f773419 but it is missing a tag which we should wait on
