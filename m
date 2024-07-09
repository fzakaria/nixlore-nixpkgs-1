From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuba: add webp support with webp-pixbuf-loader
Date: Tue, 09 Jul 2024 03:30:12 +0000
Message-ID: <325365.rc1669623215@nixpkgs.nixlore.dev>
In-Reply-To: <325365.patch.fe62576290a3@nixpkgs.nixlore.dev>
References: <325365@nixpkgs.nixlore.dev> <325365.patch.fe62576290a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325365#discussion_r1669623215
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuba/default.nix b/pkgs/applications/misc/tuba/default.nix
> @@ -86,12 +89,23 @@ stdenv.mkDerivation rec {
>      updateScript = nix-update-script { };
>    };
>  
> +  postInstall = ''
> +    # Pull in WebP support for avatars from Misskey instances.

Would be better to put comment outside
