From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebox: init at 0.13.0; nixos/homebox: init
Date: Sun, 18 Aug 2024 15:28:31 +0000
Message-ID: <320060.rc1721003388@nixpkgs.nixlore.dev>
In-Reply-To: <320060.patch.4be8e799dba7@nixpkgs.nixlore.dev>
References: <320060@nixpkgs.nixlore.dev> <320060.patch.4be8e799dba7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320060#discussion_r1721003388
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

Homepage should be updated to https://homebox.software/
