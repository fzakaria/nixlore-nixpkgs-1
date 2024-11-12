From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Tue, 12 Nov 2024 01:50:58 +0000
Message-ID: <354936.rc1837378303@nixpkgs.nixlore.dev>
In-Reply-To: <354936.rc1836999269@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev> <354936.rc1836999269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#discussion_r1837378303
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
> @@ -8,14 +8,79 @@ let
> [...]
> +  withDoc = false;
> +  buildFfplay = false;
> +  withXcb = false;
> +  withSdl2 = false;
> +  withXlib = false;
> +  withGPL = true;
> +  withVersion3 = true;
> +  withShared = true;

Same as https://github.com/NixOS/nixpkgs/pull/354936#discussion_r1837378209
