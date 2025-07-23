From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lowdown: 1.3.2 -> 2.0.2, nixVersions.nix_2_24: fix build against lowdown 2.0.2; lix: apply patches for lowdown >= 1.4
Date: Wed, 23 Jul 2025 21:44:24 +0000
Message-ID: <413730.rc2226759692@nixpkgs.nixlore.dev>
In-Reply-To: <413730.patch.413d3444bfa5@nixpkgs.nixlore.dev>
References: <413730@nixpkgs.nixlore.dev> <413730.patch.413d3444bfa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413730#discussion_r2226759692
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -168,6 +169,10 @@ lib.makeExtensible (self: {
>          hash = "sha256-b5d+HnPcyHz0ZJW1+LZl4qm4LGTB/TiaDFQVlVL2xpE=";
>        };
>  
> +      patches = [
> +        ./lix-2.91-lowdown-1.4.0.patch

We can fetchpatch this as well once https://gerrit.lix.systems/c/lix/+/3750 is applied.
