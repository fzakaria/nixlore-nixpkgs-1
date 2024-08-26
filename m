From: "nix-julia" <nix-julia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-d2: add comment for disabling tests
Date: Mon, 26 Aug 2024 17:36:32 +0000
Message-ID: <337327.rc1731585035@nixpkgs.nixlore.dev>
In-Reply-To: <337327.rc1730430800@nixpkgs.nixlore.dev>
References: <337327@nixpkgs.nixlore.dev> <337327.rc1730430800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337327#discussion_r1731585035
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

The error is "No such file or directory (os error 2)"
I'm not sure but maybe it's because some path does not work in nix
