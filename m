From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xen: documentation and build fixes
Date: Mon, 05 Aug 2024 22:24:52 +0000
Message-ID: <331867.rc1704685492@nixpkgs.nixlore.dev>
In-Reply-To: <331867.rc1704659587@nixpkgs.nixlore.dev>
References: <331867@nixpkgs.nixlore.dev> <331867.rc1704659587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331867#discussion_r1704685492
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic.nix b/pkgs/applications/virtualization/xen/generic.nix
> @@ -561,10 +562,10 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>  
>    postFixup =
> -    # Fix binaries in $out/lib/xen/bin.
> +    # Fix binaries in $out/libexec/xen/bin.

There are many superfluous comments in the Xen builder, and in my opinion, there aren't enough of them yet. When I picked up this package last month, it was in a very sorry state, and I had quite a bit of trouble figuring out what does what, as there were very few comments.
In the event that I meet a sudden demise in the near future, someone else will have an easier time maintaining this if every single fetcher, patch and function is explained.
