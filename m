From: "reedriley" <reedriley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: patch to fix unlocking encrypted fs at boot with bcachefs-tools-1.7.0
Date: Fri, 10 May 2024 13:54:15 +0000
Message-ID: <310504.rc1596784890@nixpkgs.nixlore.dev>
In-Reply-To: <310504.rc1596345831@nixpkgs.nixlore.dev>
References: <310504@nixpkgs.nixlore.dev> <310504.rc1596345831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310504#discussion_r1596784890
X-GitHub-Login: reedriley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -72,6 +73,11 @@ stdenv.mkDerivation (finalAttrs: {
>    # FIXME: Try enabling this once the default linux kernel is at least 6.7
>    doCheck = false; # needs bcachefs module loaded on builder
>  
> +  patches = [ (fetchpatch {

@onny I can't speak on behalf of upstream; but I'd presume this will be resolved with the next point release?
