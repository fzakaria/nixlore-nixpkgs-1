From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: add arch64-linux support
Date: Fri, 18 Jul 2025 16:30:44 +0000
Message-ID: <422060.rc2216450815@nixpkgs.nixlore.dev>
In-Reply-To: <422060.rc2216436490@nixpkgs.nixlore.dev>
References: <422060@nixpkgs.nixlore.dev> <422060.rc2216436490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422060#discussion_r2216450815
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparrow/package.nix b/pkgs/by-name/sp/sparrow/package.nix
> @@ -165,7 +178,6 @@ let
>  
>        rm -fR com.sparrowwallet.merged.module/com/sun/jna/freebsd-x86-64
>        rm -fR com.sparrowwallet.merged.module/com/sun/jna/freebsd-x86
> -      rm -fR com.sparrowwallet.merged.module/com/sun/jna/linux-aarch64

The `autoPatchelfHook` automatically ignores the libraries for other linux platforms.

It does seem to get tripped up with other OS's, though.
