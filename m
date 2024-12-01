From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: 0.5.1 -> 0.5.4
Date: Sun, 01 Dec 2024 09:47:10 +0000
Message-ID: <360651.rc1864803197@nixpkgs.nixlore.dev>
In-Reply-To: <360651.rc1864722040@nixpkgs.nixlore.dev>
References: <360651@nixpkgs.nixlore.dev> <360651.rc1864722040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360651#discussion_r1864803197
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
> @@ -80,47 +75,33 @@ rustPlatform.buildRustPackage {
> [...]
>    buildInputs = [
>      dbus
>      openssl
>      freetype
> -    libsoup
> -    gtk3
> -    webkitgtk_4_0
> +    libsoup_3

done
