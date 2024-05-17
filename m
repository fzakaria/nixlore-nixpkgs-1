From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] top-level/all-packages: misc changes to support native FreeBSD
Date: Fri, 17 May 2024 23:14:24 +0000
Message-ID: <311789.rc1605607957@nixpkgs.nixlore.dev>
In-Reply-To: <311789.rc1601170053@nixpkgs.nixlore.dev>
References: <311789@nixpkgs.nixlore.dev> <311789.rc1601170053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311789#discussion_r1605607957
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -193,6 +193,7 @@ with pkgs;
>        pythonInterpreter = "${python3.withPackages (ps: [ ps.pyelftools ])}/bin/python";
>        autoPatchelfScript = ../build-support/setup-hooks/auto-patchelf.py;
>      };
> +    meta.platforms = lib.platforms.linux ++ lib.platforms.freebsd;

Indeed. It is gone.
