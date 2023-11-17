From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] audacity: 3.4.1 -> 3.4.2
Date: Fri, 17 Nov 2023 01:57:38 +0000
Message-ID: <267963.rc1396586251@nixpkgs.nixlore.dev>
In-Reply-To: <267963.patch.8f69705dba34@nixpkgs.nixlore.dev>
References: <267963@nixpkgs.nixlore.dev> <267963.patch.8f69705dba34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267963#discussion_r1396586251
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -30,7 +30,7 @@
>  , libid3tag
>  , libopus
>  , libuuid
> -, ffmpeg_4
> +, ffmpeg

It might be better to pin it to `ffmpeg_6`, as `ffmpeg` may point to FFmpeg 7 in the future, which could break Audacity if it does not support 7 yet.
