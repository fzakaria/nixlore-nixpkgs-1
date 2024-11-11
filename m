From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: use pwntools beta version
Date: Mon, 11 Nov 2024 08:47:30 +0000
Message-ID: <354749.rc1836148892@nixpkgs.nixlore.dev>
In-Reply-To: <354749.rc1836141427@nixpkgs.nixlore.dev>
References: <354749@nixpkgs.nixlore.dev> <354749.rc1836141427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354749#discussion_r1836148892
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwndbg/default.nix b/pkgs/development/python-modules/pwndbg/default.nix
> @@ -41,7 +54,7 @@ buildPythonPackage rec {
>      future
>      ipython
>      psutil
> -    pwntools
> +    pwntools-beta

Your concern makes sense, but this would mean that we would always have to try and keep these packages in sync. I'm open to do so, but personally I'd prefer a way to use the specific version for this package and then make sure it can't propagate, if possible. Do you know a method here?
