From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-online-accounts: fix cross compilation
Date: Tue, 17 Dec 2024 10:34:51 +0000
Message-ID: <365814.rc1888287073@nixpkgs.nixlore.dev>
In-Reply-To: <365814.rc1888174614@nixpkgs.nixlore.dev>
References: <365814@nixpkgs.nixlore.dev> <365814.rc1888174614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365814#discussion_r1888287073
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-online-accounts/package.nix b/pkgs/by-name/gn/gnome-online-accounts/package.nix
> @@ -73,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs =
>      [
> +      dbus # used with pkg-config to install dbus service/s

Thanks.
