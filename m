From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librandombytes: init at 20240318
Date: Wed, 26 Jun 2024 23:04:37 +0000
Message-ID: <317781.rc1655616039@nixpkgs.nixlore.dev>
In-Reply-To: <317781.rc1638443328@nixpkgs.nixlore.dev>
References: <317781@nixpkgs.nixlore.dev> <317781.rc1638443328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317781#discussion_r1655616039
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librandombytes/package.nix b/pkgs/by-name/li/librandombytes/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  patches = [ ./environment-variable-tools.patch ];
> +
> +  nativeBuildInputs = [
> +    openssl
> +    python3
> +  ];
> +
> +  buildInputs = [ openssl ];

Uh, I'm not familiar enough with clang//cross compiling to know what's wrong here. Cross compiling works fine without overriding the stdenv.
