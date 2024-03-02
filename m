From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megacmd: disable freeimage
Date: Sat, 02 Mar 2024 14:30:42 +0000
Message-ID: <292794.rc1509981976@nixpkgs.nixlore.dev>
In-Reply-To: <292794.rc1509978464@nixpkgs.nixlore.dev>
References: <292794@nixpkgs.nixlore.dev> <292794.rc1509978464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292794#discussion_r1509981976
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megacmd/default.nix b/pkgs/applications/misc/megacmd/default.nix
> @@ -8,7 +8,7 @@
>    # build fails with latest ffmpeg, see https://github.com/meganz/MEGAcmd/issues/523.
>    # to be re-enabled when patch available
>    # , ffmpeg

Seems like a pretty niche use-case, as it will not build with ffmpeg. Also, I'm not sure the ffmpeg features of the sdk actually do anything in megacmd.
