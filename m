From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffsubsync: remove future dependency
Date: Mon, 23 Jun 2025 11:49:55 +0000
Message-ID: <418968.rc2161429566@nixpkgs.nixlore.dev>
In-Reply-To: <418968.rc2160413312@nixpkgs.nixlore.dev>
References: <418968@nixpkgs.nixlore.dev> <418968.rc2160413312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418968#discussion_r2161429566
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffsubsync/package.nix b/pkgs/by-name/ff/ffsubsync/package.nix
> @@ -23,7 +23,6 @@ python3.pkgs.buildPythonApplication rec {
>      charset-normalizer
>      faust-cchardet
>      ffmpeg-python
> -    future
>      numpy
>      pkgs.ffmpeg

Thanks, updated with `makeWrapper` and verified.
