From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuba: add webp support with webp-pixbuf-loader
Date: Mon, 08 Jul 2024 21:00:28 +0000
Message-ID: <325365.rc1669311341@nixpkgs.nixlore.dev>
In-Reply-To: <325365.rc1669061910@nixpkgs.nixlore.dev>
References: <325365@nixpkgs.nixlore.dev> <325365.rc1669061910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325365#discussion_r1669311341
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuba/default.nix b/pkgs/applications/misc/tuba/default.nix
> @@ -86,12 +89,21 @@ stdenv.mkDerivation rec {
>      updateScript = nix-update-script { };
>    };
>  
> +  postInstall = ''
> +    export GDK_PIXBUF_MODULE_FILE="${gnome._gdkPixbufCacheBuilder_DO_NOT_USE {

Good idea, thanks!
