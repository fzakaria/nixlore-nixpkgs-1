From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frigate: 0.13.2 -> 0.14.1
Date: Mon, 28 Oct 2024 22:15:28 +0000
Message-ID: <337388.rc1819840739@nixpkgs.nixlore.dev>
In-Reply-To: <337388.rc1819835138@nixpkgs.nixlore.dev>
References: <337388@nixpkgs.nixlore.dev> <337388.rc1819835138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337388#discussion_r1819840739
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/frigate/default.nix b/pkgs/applications/video/frigate/default.nix
> @@ -136,11 +113,12 @@ python.pkgs.buildPythonApplication rec {
> [...]
>      pyyaml
> +    pyzmq
>      requests
>      ruamel-yaml
>      scipy
>      setproctitle
> -    tensorflow
> +    tensorflow-bin

The source-built package is out of date and barely maintained with known security issues.
