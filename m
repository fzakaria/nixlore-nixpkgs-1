From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liboqs: 0.8.0 -> 0.10.0, migrate to by name
Date: Sun, 12 May 2024 23:11:05 +0000
Message-ID: <310224.rc1597732256@nixpkgs.nixlore.dev>
In-Reply-To: <310224.patch.e7694d9b4fab@nixpkgs.nixlore.dev>
References: <310224@nixpkgs.nixlore.dev> <310224.patch.e7694d9b4fab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310224#discussion_r1597732256
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liboqs/package.nix b/pkgs/by-name/li/liboqs/package.nix
> @@ -30,6 +40,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    dontFixCmake = true; # fix CMake file will give an error
> +  outputs = [ "out" "dev" ];

Nit: add a newline.
```suggestion

  outputs = [ "out" "dev" ];
```
