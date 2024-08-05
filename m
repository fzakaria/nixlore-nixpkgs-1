From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xen: documentation and build fixes
Date: Mon, 05 Aug 2024 21:43:04 +0000
Message-ID: <331867.rc1704659587@nixpkgs.nixlore.dev>
In-Reply-To: <331867.patch.13b41a1ed13a@nixpkgs.nixlore.dev>
References: <331867@nixpkgs.nixlore.dev> <331867.patch.13b41a1ed13a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331867#discussion_r1704659587
X-GitHub-Login: Mindavi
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

I think this comment is a bit superfluous since it basically repeats the line after
