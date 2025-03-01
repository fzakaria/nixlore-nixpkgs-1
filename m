From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kew: 1.5.2->3.0.3, darwin support, add darwin maintainer, derivation cleanup
Date: Sat, 01 Mar 2025 23:44:24 +0000
Message-ID: <386250.rc1976509729@nixpkgs.nixlore.dev>
In-Reply-To: <386250.rc1976509592@nixpkgs.nixlore.dev>
References: <386250@nixpkgs.nixlore.dev> <386250.rc1976509592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386250#discussion_r1976509729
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

@GaetanLepage shall I use `gitUpdater` or `nix-update-script` - I noticed this PR earlier (https://github.com/NixOS/nixpkgs/pull/383218) and I was wondering what the right approach would be here
