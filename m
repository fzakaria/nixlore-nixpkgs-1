From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spotifyd: 0.3.5-unstable-2024-02-18 -> 0.3.5-unstable-2024-07-10; enable `withKeyring` by default; refactor
Date: Mon, 15 Jul 2024 03:51:12 +0000
Message-ID: <326670.rc1677289307@nixpkgs.nixlore.dev>
In-Reply-To: <326670.patch.93a6079c14e8@nixpkgs.nixlore.dev>
References: <326670@nixpkgs.nixlore.dev> <326670.patch.93a6079c14e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326670#discussion_r1677289307
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotifyd/package.nix b/pkgs/by-name/sp/spotifyd/package.nix
> @@ -15,7 +15,7 @@
>    withPortAudio ? stdenv.isDarwin,
>    portaudio,
>    withMpris ? stdenv.isLinux,
> -  withKeyring ? false,
> +  withKeyring ? true,

This can be `stdenv.isLinux` I believe
