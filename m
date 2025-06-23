From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Mon, 23 Jun 2025 11:28:55 +0000
Message-ID: <392710.rc2161389808@nixpkgs.nixlore.dev>
In-Reply-To: <392710.rc2157934542@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev> <392710.rc2157934542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2161389808
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgrx/default.nix b/pkgs/development/tools/rust/cargo-pgrx/default.nix
> @@ -76,4 +76,9 @@ in
>      cargoHash = "sha256-pnMxWWfvr1/AEp8DvG4awig8zjdHizJHoZ5RJA8CL08=";
>    };
>  
> +  cargo-pgrx_0_14_1 = generic {

> Upstream maintainer says there is no breaking changes in patch version.

@happysalada where did you find this? I've been trying to find it in the PGRX repo but no luck.

@wolfgangwalther Even if there are no breaking changes in patch versions, it could still be a good idea to make this a required argument, since it is bound to break whenever the minor version is bumped. Perhaps we could even unify all the minor versions (e.g., have only `cargo-pgrx_0_12` instead of `cargo-pgrx_0_12_6` and so on)?
