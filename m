From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: add native dialog
Date: Sat, 21 Jun 2025 19:00:30 +0000
Message-ID: <416597.rc2160119143@nixpkgs.nixlore.dev>
In-Reply-To: <416597.rc2160114465@nixpkgs.nixlore.dev>
References: <416597@nixpkgs.nixlore.dev> <416597.rc2160114465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416597#discussion_r2160119143
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
> @@ -200,6 +202,7 @@ stdenv.mkDerivation (finalAttrs: {
>                libjpeg
>                libwebp
>                optipng
> +              zenity

so just leave it to the user. ok, i'll remove that.
