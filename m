From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsnapper: drop nose dependency
Date: Sat, 17 Aug 2024 23:46:14 +0000
Message-ID: <334462.rc1720854318@nixpkgs.nixlore.dev>
In-Reply-To: <334462.rc1720850333@nixpkgs.nixlore.dev>
References: <334462@nixpkgs.nixlore.dev> <334462.rc1720850333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334462#discussion_r1720854318
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tarsnapper/default.nix b/pkgs/tools/backup/tarsnapper/default.nix
> @@ -23,6 +23,10 @@ python3Packages.buildPythonApplication rec {
>        url = "https://github.com/miracle2k/tarsnapper/commit/2ee33ce748b9bb42d559cc2c0104115732cb4150.patch";
>        hash = "sha256-fEXGhzlfB+J5lw1pcsC5Ne7I8UMnDzwyyCx/zm15+fU=";
>      })
> +    (fetchpatch {
> +      url = "https://github.com/miracle2k/tarsnapper/commit/eace01f3085fba8a6421d4f19110b814511e5170.patch?full_index=1";
> +      hash = "sha256-2YPb7iaAusT1DkISfOWs72jr/GBY/qG5qFyRlnVt0IY=";
> +    })

Using the origin repo in the URLs is less prone to bitrotting, but yes we need comments linking to PRs here at least. Haven’t had the chance to look at the rest of this yet.
