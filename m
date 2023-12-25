From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add ghostscript
Date: Mon, 25 Dec 2023 22:18:55 +0000
Message-ID: <272552.rc1436159841@nixpkgs.nixlore.dev>
In-Reply-To: <272552.rc1425954564@nixpkgs.nixlore.dev>
References: <272552@nixpkgs.nixlore.dev> <272552.rc1425954564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272552#discussion_r1436159841
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
> @@ -34,6 +34,7 @@ with lib;
>        ffmpeg_5 = super.ffmpeg_5.override { ffmpegVariant = "headless"; };
>        # dep of graphviz, libXpm is optional for Xpm support
>        gd = super.gd.override { withXorg = false; };
> +      ghostscript = super.ghostscript.override { cupsSupport = false; x11Support = false; };

So it means without x11, cups adds a lot?
