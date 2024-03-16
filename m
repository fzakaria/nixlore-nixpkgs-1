From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marimo: init at 0.3.3
Date: Sat, 16 Mar 2024 19:25:40 +0000
Message-ID: <294793.rc1527229845@nixpkgs.nixlore.dev>
In-Reply-To: <294793.rc1521805652@nixpkgs.nixlore.dev>
References: <294793@nixpkgs.nixlore.dev> <294793.rc1521805652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294793#discussion_r1527229845
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    uvicorn
> +    starlette
> +    websockets
> +    docutils
> +    black
> +  ];
> +
> +  meta = with lib; {

removed platforms.all
