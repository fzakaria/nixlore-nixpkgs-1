From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdd: 0.2.0 -> 0.4.3
Date: Fri, 04 Jul 2025 05:02:46 +0000
Message-ID: <422148.rc2184415436@nixpkgs.nixlore.dev>
In-Reply-To: <422148.rc2183278896@nixpkgs.nixlore.dev>
References: <422148@nixpkgs.nixlore.dev> <422148.rc2183278896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422148#discussion_r2184415436
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jd/jdd/package.nix b/pkgs/by-name/jd/jdd/package.nix
> @@ -5,36 +5,30 @@
>    versionCheckHook,
>  }:
>  
> -buildGoModule (finalAttrs: {
> +buildGoModule rec {

Yes, finalattrs is now the way it should be done. Avoid rec.
