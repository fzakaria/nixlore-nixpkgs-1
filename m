From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.scalene: fix build on Linux and Darwin
Date: Thu, 11 Jul 2024 16:51:04 +0000
Message-ID: <326169.rc1674352430@nixpkgs.nixlore.dev>
In-Reply-To: <326169.rc1673419302@nixpkgs.nixlore.dev>
References: <326169@nixpkgs.nixlore.dev> <326169.rc1673419302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326169#discussion_r1674352430
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
> @@ -10,9 +11,11 @@
> [...]
>    numpy,
>    psutil,
> -  pynvml,
> +  pynvml, # to be removed on next release
> +  nvidia-ml-py,
>    pytestCheckHook,
>    pythonOlder,
> +  python3,

Fixed in the update I just pushed.

[f08d1e0](https://github.com/NixOS/nixpkgs/commit/f08d1e080da168003a287f3c6bf7c9c7912d9d55)
