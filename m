From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taglib: 1.13.1 -> 2.0.2
Date: Thu, 12 Dec 2024 15:15:08 +0000
Message-ID: <295648.rc1882349698@nixpkgs.nixlore.dev>
In-Reply-To: <295648.rc1814484805@nixpkgs.nixlore.dev>
References: <295648@nixpkgs.nixlore.dev> <295648.rc1814484805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295648#discussion_r1882349698
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/taglib/default.nix b/pkgs/development/libraries/taglib/default.nix
> @@ -2,32 +2,27 @@
> [...]
> -  cmakeFlags = [
> -    "-DBUILD_SHARED_LIBS=ON"
> -    # Workaround unconditional ${prefix} until upstream is fixed:
> -    #   https://github.com/taglib/taglib/issues/1098
> -    "-DCMAKE_INSTALL_LIBDIR=lib"
> -    "-DCMAKE_INSTALL_INCLUDEDIR=include"
> -  ];
> +  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];

Thanks!
