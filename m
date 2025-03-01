From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kew: 1.5.2->3.0.3, darwin support, add darwin maintainer, derivation cleanup
Date: Sat, 01 Mar 2025 23:51:09 +0000
Message-ID: <386250.rc1976510503@nixpkgs.nixlore.dev>
In-Reply-To: <386250.rc1976509592@nixpkgs.nixlore.dev>
References: <386250@nixpkgs.nixlore.dev> <386250.rc1976509592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386250#discussion_r1976510503
X-GitHub-Login: GaetanLepage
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

`gitUpdater` is less capable than `nix-update-script` but here, both will work just fine.
`gitUpdater` has the advantage of not being a separate project.
Honestly I don't have a strong opinion about choosing one or the other.
