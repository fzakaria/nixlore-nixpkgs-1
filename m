From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Thu, 17 Apr 2025 02:57:11 +0000
Message-ID: <398813.rc2048106695@nixpkgs.nixlore.dev>
In-Reply-To: <398813.rc2048048360@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev> <398813.rc2048048360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#discussion_r2048106695
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph5/default.nix b/pkgs/applications/networking/geph5/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    libxkbcommon
> +    openssl
> +    jemalloc
> +    sqlite
> +    vulkan-loader
> +    wayland
> +  ];
> +

> or substituteInPlace the shell script.

This could be a reference.
https://github.com/NixOS/nixpkgs/blob/c02cda63633f02749b3bc95992be02289e03b0b0/pkgs/by-name/or/orjail/package.nix#L44

https://github.com/NixOS/nixpkgs/blob/0483b952fad922bfc197b2839662b40c5a71c461/pkgs/by-name/mi/miredo/package.nix#L25
