From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-desktop: remove version number from name
Date: Wed, 02 Oct 2024 17:21:48 +0000
Message-ID: <345754.rc1784934910@nixpkgs.nixlore.dev>
In-Reply-To: <345754.patch.4e3b69e11085@nixpkgs.nixlore.dev>
References: <345754@nixpkgs.nixlore.dev> <345754.patch.4e3b69e11085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345754#discussion_r1784934910
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-desktop/update.sh b/pkgs/by-name/pl/plex-desktop/update.sh
> @@ -73,6 +73,7 @@ sed --regexp-extended \
>  # try to build the updated version
>  #
>  
> +export NIXPKGS_ALLOW_UNFREE=1

I'm not sure if this is the best way to do this. I mean realistically this isn't a _big_ deal because its just a nixpkgs script
