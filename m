From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: init at 22+36
Date: Fri, 15 Mar 2024 09:49:32 +0000
Message-ID: <295440.rc1526018236@nixpkgs.nixlore.dev>
In-Reply-To: <295440.rc1525895692@nixpkgs.nixlore.dev>
References: <295440@nixpkgs.nixlore.dev> <295440.rc1525895692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295440#discussion_r1526018236
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/22.nix b/pkgs/development/compilers/openjdk/22.nix
> @@ -0,0 +1,258 @@
> [...]
> +      "--with-native-debug-symbols=internal"
> +      "--with-libjpeg=system"
> +      "--with-giflib=system"
> +      "--with-libpng=system"
> +      "--with-zlib=system"
> +      "--with-lcms=system"
> +      "--with-stdc++lib=dynamic"
> +    ] ++ lib.optional stdenv.isx86_64 "--with-jvm-features=zgc"

good catch, removed.

We should do the same for openjdk21
