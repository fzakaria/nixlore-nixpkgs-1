From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygreat: 2019.5.1.dev0 -> 2024.0.2
Date: Thu, 07 Nov 2024 10:51:49 +0000
Message-ID: <353406.rc1832468972@nixpkgs.nixlore.dev>
In-Reply-To: <353406.rc1827755533@nixpkgs.nixlore.dev>
References: <353406@nixpkgs.nixlore.dev> <353406.rc1827755533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353406#discussion_r1832468972
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygreat/default.nix b/pkgs/development/python-modules/pygreat/default.nix
> @@ -1,41 +1,52 @@
> [...]
> +  pythonRemoveDeps = [
> +    "backports.functools-lru-cache"
> +  ];
> +
>    propagatedBuildInputs = [
>      future
>      pyusb
>    ];

Can we set doCheck explicit to false?
