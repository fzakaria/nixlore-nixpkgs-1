From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vorta: cleanup
Date: Fri, 10 Jan 2025 10:37:38 +0000
Message-ID: <372512.rc1910179474@nixpkgs.nixlore.dev>
In-Reply-To: <372512.rc1909948519@nixpkgs.nixlore.dev>
References: <372512@nixpkgs.nixlore.dev> <372512.rc1909948519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372512#discussion_r1910179474
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/vorta/default.nix b/pkgs/applications/backup/vorta/default.nix
> @@ -23,26 +24,30 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    packaging
>      peewee
> -    pyqt6
> +    platformdirs
>      psutil
> +    pyqt6
>      secretstorage
>      setuptools

It's still there.
