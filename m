From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.6.1 -> 1.7.3
Date: Sat, 23 Mar 2024 20:22:10 +0000
Message-ID: <297984.rc1536687613@nixpkgs.nixlore.dev>
In-Reply-To: <297984.rc1536638594@nixpkgs.nixlore.dev>
References: <297984@nixpkgs.nixlore.dev> <297984.rc1536638594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297984#discussion_r1536687613
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -26,7 +26,7 @@
>  , numactl
>  , writeText
>    # Processing, video codecs, containers
> -, ffmpeg_5-full
> +, ffmpeg-full

See https://github.com/NixOS/nixpkgs/issues/271863 for context
