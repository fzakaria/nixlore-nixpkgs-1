From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffsubsync: remove future dependency
Date: Mon, 23 Jun 2025 03:42:48 +0000
Message-ID: <418968.rc2160660593@nixpkgs.nixlore.dev>
In-Reply-To: <418968.rc2160413312@nixpkgs.nixlore.dev>
References: <418968@nixpkgs.nixlore.dev> <418968.rc2160413312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418968#discussion_r2160660593
X-GitHub-Login: dotlambda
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

`dependencies` is only for Python packages.
I suggest you hardcode the path to ffmpeg or add it to PATH using makeWrapper.
