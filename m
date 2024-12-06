From: "benan789" <benan789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPgrxExtension: allow --package flag in cargo pgrx package
Date: Fri, 06 Dec 2024 06:42:59 +0000
Message-ID: <362172.rc1872677748@nixpkgs.nixlore.dev>
In-Reply-To: <362172.rc1872195588@nixpkgs.nixlore.dev>
References: <362172@nixpkgs.nixlore.dev> <362172.rc1872195588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362172#discussion_r1872677748
X-GitHub-Login: benan789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
> @@ -51,13 +51,13 @@
>  , buildType ? "release"
>  , buildFeatures ? [ ]
>  , cargoBuildFlags ? [ ]
> +, cargoPackageFlags ? [ ]

Ok, I had an outdated flake.lock lol. cargoBuildFlags does work with  --package. I'll close the pr, thanks!
