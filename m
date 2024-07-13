From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 13 Jul 2024 21:30:57 +0000
Message-ID: <307880.rc1676951535@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1676862743@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1676862743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1676951535
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtapi/package.nix b/pkgs/by-name/li/libtapi/package.nix
> @@ -0,0 +1,180 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +    python3
> +  ];
> +
> +  cmakeDir = "../llvm";

It actually relative to the build directory which is `source/build`, so `cmakeDir` resolves to `source/llvm`.
