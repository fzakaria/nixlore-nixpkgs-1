From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uriparser: build from source repository, not from release tarball
Date: Tue, 08 Jul 2025 04:25:59 +0000
Message-ID: <423126.rc2191445722@nixpkgs.nixlore.dev>
In-Reply-To: <423126.rc2191334065@nixpkgs.nixlore.dev>
References: <423126@nixpkgs.nixlore.dev> <423126.rc2191334065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423126#discussion_r2191445722
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/uriparser/package.nix b/pkgs/by-name/ur/uriparser/package.nix
> @@ -1,32 +1,33 @@
> [...]
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "uriparser";
>    version = "0.9.8";
>  
> -  # Release tarball differs from source tarball

Thanks for explaining!
