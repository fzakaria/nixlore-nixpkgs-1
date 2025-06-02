From: "adamjhf" <adamjhf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-leptos: 0.2.28 -> 0.2.35
Date: Mon, 02 Jun 2025 12:12:51 +0000
Message-ID: <409736.rc2120964118@nixpkgs.nixlore.dev>
In-Reply-To: <409736.rc2119200206@nixpkgs.nixlore.dev>
References: <409736@nixpkgs.nixlore.dev> <409736.rc2119200206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409736#discussion_r2120964118
X-GitHub-Login: adamjhf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-leptos/package.nix b/pkgs/by-name/ca/cargo-leptos/package.nix
> @@ -1,26 +1,35 @@
> [...]
> -  cargoHash = "sha256-Da9ei4yAOfhSQmQgrUDZCmMeJXTfGnYhI1+L0JT/ECs=";
> +  cargoHash = "sha256-O/JyB47UP6rLeAG1rt1dXhaKfZ71QPg7qAeciHAvrAk=";
>  
>    # https://github.com/leptos-rs/cargo-leptos#dependencies
>    buildFeatures = [ "no_downloads" ]; # cargo-leptos will try to install missing dependencies on its own otherwise
>    doCheck = false; # Check phase tries to query crates.io
>  
> +  nativeBuildInputs = [ perl ]; # Compile vendored-openssl

Patched Cargo.toml to remove used of `vendored-openssl`.
