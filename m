From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdenlive: Use ffmpeg-full for mlt
Date: Thu, 07 Dec 2023 16:24:58 +0000
Message-ID: <272656.rc1419237896@nixpkgs.nixlore.dev>
In-Reply-To: <272656.rc1418921858@nixpkgs.nixlore.dev>
References: <272656@nixpkgs.nixlore.dev> <272656.rc1418921858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272656#discussion_r1419237896
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kdenlive/default.nix b/pkgs/applications/kde/kdenlive/default.nix
> @@ -36,6 +36,11 @@
>  , wrapGAppsHook
>  }:
>  
> +let
> +  mlt-full = mlt.override {

Yeah. That is what I would have done. But I don't think there are any strong guidelines here. I wouldn't block either way if you prefer this.
