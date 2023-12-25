From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: set sourceProvenance for bootstrap binary
Date: Mon, 25 Dec 2023 19:53:29 +0000
Message-ID: <275214.rc1436146259@nixpkgs.nixlore.dev>
In-Reply-To: <275214.rc1436092698@nixpkgs.nixlore.dev>
References: <275214@nixpkgs.nixlore.dev> <275214.rc1436092698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275214#discussion_r1436146259
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -71,6 +72,7 @@ rec {
>  
>      meta = with lib; {
>        homepage = "http://www.rust-lang.org/";
> +      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>        description = "A safe, concurrent, practical language";

Thanks! :)
