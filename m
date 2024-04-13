From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi: 20.5 -> 21.0
Date: Sat, 13 Apr 2024 11:31:41 +0000
Message-ID: <303497.rc1563968410@nixpkgs.nixlore.dev>
In-Reply-To: <303497.rc1563954939@nixpkgs.nixlore.dev>
References: <303497@nixpkgs.nixlore.dev> <303497.rc1563954939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303497#discussion_r1563968410
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35902,15 +35902,18 @@ with pkgs;
>    kodiPackages = recurseIntoAttrs (kodi.packages);
>  
>    kodi = callPackage ../applications/video/kodi {
> +    ffmpeg = ffmpeg_6-full;

we need version 6 specifically

i assume we want the `full` variant
