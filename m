From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-packager: Init at 0.11.5
Date: Sun, 13 Jul 2025 09:27:06 +0000
Message-ID: <424732.rc2203257624@nixpkgs.nixlore.dev>
In-Reply-To: <424732.rc2203233642@nixpkgs.nixlore.dev>
References: <424732@nixpkgs.nixlore.dev> <424732.rc2203233642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424732#discussion_r2203257624
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-packager/package.nix b/pkgs/by-name/ca/cargo-packager/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-/RYo48zO/PPEZ2QZgcTqL8rvXvPZ5pGUquKG+Z7FWnk=";
> +
> +  meta = {
> +    description = "Rust executable packager, bundler and updater";
> +    mainProgram = "cargo-packager";
> +    homepage = "https://github.com/crabnebula-dev/cargo-packager";

resolved by: f4c9aac425250fa46c84331bcd7ecdc16e4d6926
