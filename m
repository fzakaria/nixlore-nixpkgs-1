From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] extempore: init v0.8.9
Date: Sun, 26 Jan 2025 22:01:17 +0000
Message-ID: <373998.rc1929881160@nixpkgs.nixlore.dev>
In-Reply-To: <373998.patch.9d46e5e055c8@nixpkgs.nixlore.dev>
References: <373998@nixpkgs.nixlore.dev> <373998.patch.9d46e5e055c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373998#discussion_r1929881160
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/extempore/default.nix b/pkgs/development/compilers/extempore/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
> +  ];
> +
> +  NIX_CFLAGS_COMPILE = "-I${libGL.dev}/include";
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {

No `with lib` for meta please.
