From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] corrscope: 0.8.1 -> 0.9.0
Date: Fri, 15 Mar 2024 12:14:29 +0000
Message-ID: <295607.rc1526204007@nixpkgs.nixlore.dev>
In-Reply-To: <295607.rc1523253232@nixpkgs.nixlore.dev>
References: <295607@nixpkgs.nixlore.dev> <295607.rc1523253232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295607#discussion_r1526204007
X-GitHub-Login: SuperSandro2000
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

see #296128
