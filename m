From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: add arch64-linux support
Date: Thu, 03 Jul 2025 19:48:20 +0000
Message-ID: <422060.rc2183640448@nixpkgs.nixlore.dev>
In-Reply-To: <422060.patch.815ad2015eaa@nixpkgs.nixlore.dev>
References: <422060@nixpkgs.nixlore.dev> <422060.patch.815ad2015eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422060#discussion_r2183640448
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparrow/package.nix b/pkgs/by-name/sp/sparrow/package.nix
> @@ -184,17 +195,16 @@ let
> [...]
>        rm -fR com.nativelibs4java.bridj/org/bridj/lib/linux_armhf
>        rm -fR com.nativelibs4java.bridj/org/bridj/lib/linux_x86
>        rm -fR com.nativelibs4java.bridj/org/bridj/lib/sunos_x64
>        rm -fR com.nativelibs4java.bridj/org/bridj/lib/sunos_x86
> -      rm -fR com.sparrowwallet.merged.module/linux-aarch64
>        rm -fR com.sparrowwallet.merged.module/linux-arm
>        rm -fR com.sparrowwallet.merged.module/linux-x86
> +      rm -fR com.fazecast.jSerialComm/FreeBSD

Technically, this line isn't related to adding `aarch64-linux`, but it's ok with me.
