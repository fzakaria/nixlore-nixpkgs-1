From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nv-codec-headers: 12.0.16.0 -> 12.1.14.0 ;ffmpeg: 6.0 -> 6.1; jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1;
Date: Sun, 03 Dec 2023 10:38:39 +0000
Message-ID: <271837.rc1413044536@nixpkgs.nixlore.dev>
In-Reply-To: <271837.rc1413041183@nixpkgs.nixlore.dev>
References: <271837@nixpkgs.nixlore.dev> <271837.rc1413041183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271837#discussion_r1413044536
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-screenrec/default.nix b/pkgs/tools/wayland/wl-screenrec/default.nix
> @@ -3,7 +3,7 @@
>  , fetchFromGitHub
>  , pkg-config
>  , libdrm
> -, ffmpeg
> +, ffmpeg_5

Done.
