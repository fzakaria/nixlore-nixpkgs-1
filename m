From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: fix issues with package
Date: Fri, 03 Nov 2023 00:37:37 +0000
Message-ID: <264411.rc1380929203@nixpkgs.nixlore.dev>
In-Reply-To: <264411.patch.758e0ef541aa@nixpkgs.nixlore.dev>
References: <264411@nixpkgs.nixlore.dev> <264411.patch.758e0ef541aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264411#discussion_r1380929203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nominatim/default.nix b/pkgs/servers/nominatim/default.nix
> @@ -36,21 +37,19 @@ stdenv.mkDerivation rec {
> [...]
> +      psutil
> +      jinja2
> +      pyicu
> +      datrie
> +    ]))
>      # python3Packages.pylint  # We don't want to run pylint because the package could break on pylint bumps which is really annoying.
>      # python3Packages.pytest  # disabled since I can't get it to run tests anyway
>      # python3Packages.behave  # disabled since I can't get it to run tests anyway

We should update or remove those comments
