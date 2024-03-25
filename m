From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.6.1 -> 1.7.3
Date: Mon, 25 Mar 2024 10:20:13 +0000
Message-ID: <297984.rc1537357470@nixpkgs.nixlore.dev>
In-Reply-To: <297984.rc1536638594@nixpkgs.nixlore.dev>
References: <297984@nixpkgs.nixlore.dev> <297984.rc1536638594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297984#discussion_r1537357470
X-GitHub-Login: uninsane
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

[here's](https://github.com/NixOS/nixpkgs/pull/52453#issuecomment-450206408) the commit which switched Handbrake to ffmpeg-full. the explanation was:

> FFMpeg-full has more codecs/containers for input and more processing possibilities, which seems sane for the rich video transcoder.

i could test a build with stock ffmpeg if you'd like to revisit this, but i don't have any test suite to judge the practical effects of such a change.
