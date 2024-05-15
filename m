From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 14:31:40 +0000
Message-ID: <311836.rc1601761561@nixpkgs.nixlore.dev>
In-Reply-To: <311836.rc1601229126@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.rc1601229126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1601761561
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libc/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libc/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    include
> +    csu
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = builtins.toString [ "-B${csu}/lib" ];

There used to be more things in the list :sweat_smile:
