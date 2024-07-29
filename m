From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: 3.3.0 -> 3.3.2
Date: Mon, 29 Jul 2024 14:56:36 +0000
Message-ID: <326698.rc1695386430@nixpkgs.nixlore.dev>
In-Reply-To: <326698.rc1695293792@nixpkgs.nixlore.dev>
References: <326698@nixpkgs.nixlore.dev> <326698.rc1695293792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326698#discussion_r1695386430
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/newsflash/default.nix b/pkgs/applications/networking/feedreaders/newsflash/default.nix
> @@ -28,44 +28,31 @@
> [...]
> -
>    postPatch = ''
>      patchShebangs build-aux/cargo.sh
> +    meson rewrite kwargs set project / version '${finalAttrs.version}'
>    '';
>  
> -  strictDeps = true;
> +  # strictDeps = true;

Oh idk may be a mistake
