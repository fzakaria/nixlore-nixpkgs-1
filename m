From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tytools: 0.9.8 -> 0.9.9
Date: Wed, 05 Mar 2025 10:53:23 +0000
Message-ID: <385393.rc1981161496@nixpkgs.nixlore.dev>
In-Reply-To: <385393.rc1979267236@nixpkgs.nixlore.dev>
References: <385393@nixpkgs.nixlore.dev> <385393.rc1979267236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385393#discussion_r1981161496
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/tytools/default.nix b/pkgs/development/embedded/tytools/default.nix
> @@ -5,29 +5,45 @@
> [...]
>    ];
> +
>    buildInputs = [
> -    qtbase
> +    qt6.qtbase
>    ];
>  
> +  buildPhase = ''

Done in both phases.
