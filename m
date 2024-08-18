From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fh: 0.1.10 -> 0.1.16, fix build
Date: Sun, 18 Aug 2024 10:44:26 +0000
Message-ID: <331327.rc1720947661@nixpkgs.nixlore.dev>
In-Reply-To: <331327.rc1720934654@nixpkgs.nixlore.dev>
References: <331327@nixpkgs.nixlore.dev> <331327.rc1720934654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331327#discussion_r1720947661
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/fh/default.nix b/pkgs/tools/nix/fh/default.nix
> @@ -6,30 +6,34 @@
> [...]
>    ];
>  
> -  buildInputs = lib.optionals stdenv.isDarwin [
> -    darwin.apple_sdk.frameworks.Security
> -    gcc.cc.lib
> -  ];
> +  buildInputs =
> +    [ cacert ]

Done, store path did not change.
