From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dogedns: init at 0.2.6
Date: Sat, 20 Apr 2024 07:43:25 +0000
Message-ID: <305139.rc1573196724@nixpkgs.nixlore.dev>
In-Reply-To: <305139.patch.6ec76d93988e@nixpkgs.nixlore.dev>
References: <305139@nixpkgs.nixlore.dev> <305139.patch.6ec76d93988e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305139#discussion_r1573196724
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dogedns/package.nix b/pkgs/by-name/do/dogedns/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    ./remove-date-info.patch
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles pandoc ]
> +    ++ lib.optionals stdenv.isLinux [ pkg-config ];
> +  buildInputs = lib.optionals stdenv.isLinux [ openssl ]
> +    ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
> +

Completions and manpages are not installed. Please refer to dogdns.
