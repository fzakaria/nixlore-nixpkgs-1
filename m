From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Sun, 10 Nov 2024 09:22:08 +0000
Message-ID: <354936.rc1835635770@nixpkgs.nixlore.dev>
In-Reply-To: <354936.rc1835634852@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev> <354936.rc1835634852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#discussion_r1835635770
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
> @@ -8,14 +8,55 @@ let
> [...]
> +  withPlacebo = true;
> +  withVulkan = true;
> +  withVaapi = true;
> +  withAmf = true;
> +  withVpl = true;
> +  withMfx = false;
> +  withNvcodec = true;
> +  # --enable-cuda = true; # unfree

Indeed, I thought this was nvcc flag. Thanks!
