From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Fri, 20 Jun 2025 06:54:03 +0000
Message-ID: <392710.rc2158193361@nixpkgs.nixlore.dev>
In-Reply-To: <392710.rc2157934542@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev> <392710.rc2157934542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2158193361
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

I believe pgrx should always be pinned to the version in upstream's Cargo.toml, but I can try and see if it still builds.

PS: I'm going to be away for the next ~48h, will try that afterwards.
