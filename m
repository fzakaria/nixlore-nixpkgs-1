From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] corrscope: 0.8.1 -> 0.9.0
Date: Thu, 11 Apr 2024 21:44:08 +0000
Message-ID: <295607.rc1561788808@nixpkgs.nixlore.dev>
In-Reply-To: <295607.rc1523253232@nixpkgs.nixlore.dev>
References: <295607@nixpkgs.nixlore.dev> <295607.rc1523253232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295607#discussion_r1561788808
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corrscope/package.nix b/pkgs/by-name/co/corrscope/package.nix
> @@ -1,49 +1,39 @@
> [...]
> +  ]) ++ (with python3Packages; [
>      poetry-core
>      pythonRelaxDepsHook
>    ]);
>  
>    buildInputs = [
> -    ffmpeg
> +    ffmpeg-full

Switched to regular `ffmpeg` now, and tested that it works fine.
