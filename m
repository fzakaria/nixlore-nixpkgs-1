From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebox: init at 0.13.0; nixos/homebox: init
Date: Fri, 06 Sep 2024 06:45:43 +0000
Message-ID: <320060.rc1746589422@nixpkgs.nixlore.dev>
In-Reply-To: <320060.rc1721003388@nixpkgs.nixlore.dev>
References: <320060@nixpkgs.nixlore.dev> <320060.rc1721003388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320060#discussion_r1746589422
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    "-extldflags=-static"
> +    "-X main.version=${version}"
> +    "-X main.commit=${version}"
> +  ];
> +
> +  meta = {
> +    mainProgram = "api";
> +    homepage = "https://hay-kot.github.io/homebox/";

https://github.com/NixOS/nixpkgs/pull/340001
