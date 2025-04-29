From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devpod-desktop: refactor; devpod{,-desktop}: 0.5.20 -> 0.6.15
Date: Tue, 29 Apr 2025 15:38:27 +0000
Message-ID: <341884.rc2066848565@nixpkgs.nixlore.dev>
In-Reply-To: <341884.rc2066811896@nixpkgs.nixlore.dev>
References: <341884@nixpkgs.nixlore.dev> <341884.rc2066811896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341884#discussion_r2066848565
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpod/default.nix b/pkgs/development/tools/devpod/default.nix
> @@ -131,26 +141,33 @@ let
>      buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
>        glib-networking
>        libayatana-appindicator
> -      libsoup_2_4
>        openssl
> -      webkitgtk_4_0
> +      webkitgtk_4_1

> AIUI

Look at other packages and the recent treewide PRs from @LordGrimmauld we always used specific versions not just webkitgtk :P
