From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kew: 1.5.2->3.0.3, darwin support, add darwin maintainer, derivation cleanup
Date: Sat, 01 Mar 2025 23:49:06 +0000
Message-ID: <386250.rc1976510331@nixpkgs.nixlore.dev>
In-Reply-To: <386250.rc1976509592@nixpkgs.nixlore.dev>
References: <386250@nixpkgs.nixlore.dev> <386250.rc1976509592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386250#discussion_r1976510331
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
> @@ -1,39 +1,57 @@
> [...]
> +    faad2
> +    libogg
> +  ];
>  
>    installFlags = [
>      "MAN_DIR=${placeholder "out"}/share/man"
>      "PREFIX=${placeholder "out"}"
>    ];

I've used `gitUpdater` for now , see commit https://github.com/NixOS/nixpkgs/pull/386250/commits/5cd4640cb882e26b86bbf12dc78f5dfe3d10f352
