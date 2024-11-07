From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-risczero: 0.17.0 -> 1.1.2
Date: Thu, 07 Nov 2024 03:06:19 +0000
Message-ID: <353953.rc1831988373@nixpkgs.nixlore.dev>
In-Reply-To: <353953.rc1831987906@nixpkgs.nixlore.dev>
References: <353953@nixpkgs.nixlore.dev> <353953.rc1831987906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353953#discussion_r1831988373
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-risczero/package.nix b/pkgs/by-name/ca/cargo-risczero/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs =
> +    [
> +      openssl
> +    ]

Sorry, accidentally forgot to include the semicolon.
