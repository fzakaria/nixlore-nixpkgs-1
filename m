From: "nix-julia" <nix-julia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-d2: add comment for disabling tests
Date: Wed, 28 Aug 2024 13:50:21 +0000
Message-ID: <337327.rc1734721234@nixpkgs.nixlore.dev>
In-Reply-To: <337327.rc1730430800@nixpkgs.nixlore.dev>
References: <337327@nixpkgs.nixlore.dev> <337327.rc1730430800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337327#discussion_r1734721234
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-d2/package.nix b/pkgs/by-name/md/mdbook-d2/package.nix
> @@ -17,6 +17,7 @@ rustPlatform.buildRustPackage rec {
>    };
>  
>    cargoHash = "sha256-lZ92vvRYXEBMx6ka8RP1wXctf73QNp5rNE8n7O96AEc=";
> +  # disabling tests because integration tests don't pass

[this d2 directory](https://github.com/danieleades/mdbook-d2/blob/main/tests/render.rs#L26) was empty in nix test environment
but in normal testing with cargo it's ok and contains the svg file
Sorry i'm exhausted and think fixing this need someone who knows more rust and nix then me😞
