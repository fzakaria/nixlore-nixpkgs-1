From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] saunafs: init at 4.0.1
Date: Sat, 30 Mar 2024 19:03:50 +0000
Message-ID: <297811.rc1545480375@nixpkgs.nixlore.dev>
In-Reply-To: <297811.rc1545462114@nixpkgs.nixlore.dev>
References: <297811@nixpkgs.nixlore.dev> <297811.rc1545462114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297811#discussion_r1545480375
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/saunafs/package.nix b/pkgs/by-name/sa/saunafs/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    (boost175.override { stdenv = gcc11Stdenv; })
> +    (yaml-cpp.override { stdenv = gcc11Stdenv; })

You can see ther examples of fixing issues like this here:

https://github.com/yanet-platform/yanet/compare/main...GeorgyKirichenko:yanet:fix-compilation
