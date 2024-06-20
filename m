From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] *bsd.mkDerivation: Fix comment about `STRIPBIN`
Date: Thu, 20 Jun 2024 14:52:47 +0000
Message-ID: <321270.rc1647718506@nixpkgs.nixlore.dev>
In-Reply-To: <321270.patch.1743662e5566@nixpkgs.nixlore.dev>
References: <321270@nixpkgs.nixlore.dev> <321270.patch.1743662e5566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321270#discussion_r1647718506
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
> @@ -89,7 +89,7 @@ lib.makeOverridable (
>        # TODO should CC wrapper set this?
>        CPP = "${stdenv'.cc.targetPrefix}cpp";
>  
> -      # Since STRIP below is the flag
> +      # Since STRIP in `makeFlags` is has to be a flag, not the binary itself

wait hang on. this is some really bad grammar lol

remove the `is`
