From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notify-client: init at 0.1.5
Date: Sun, 24 Mar 2024 09:38:46 +0000
Message-ID: <295935.rc1536776560@nixpkgs.nixlore.dev>
In-Reply-To: <295935.r1956513175@nixpkgs.nixlore.dev>
References: <295935@nixpkgs.nixlore.dev> <295935.r1956513175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295935#discussion_r1536776560
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-notify/package.nix b/pkgs/by-name/gn/gnome-notify/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +, desktop-file-utils
> +, libadwaita
> +, gtksourceview5
> +, openssl
> +, sqlite
> +}:
> +
> +stdenv.mkDerivation rec {

Maybe switch to using finalAttrs instead of rec
