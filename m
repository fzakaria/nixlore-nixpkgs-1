From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: 1.1.0 -> 1.2.0
Date: Sun, 22 Oct 2023 17:15:56 +0000
Message-ID: <262774.rc1367940018@nixpkgs.nixlore.dev>
In-Reply-To: <262774.patch.c22f238112c7@nixpkgs.nixlore.dev>
References: <262774@nixpkgs.nixlore.dev> <262774.patch.c22f238112c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262774#discussion_r1367940018
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
> @@ -41,13 +40,14 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      "ark-secret-scalar-0.0.2" = "sha256-Tcrz2tT561ICAJzMgarSTOnaUEPeTFKZzE7rkdL3eUQ=";
> +      "common-0.1.0" = "sha256-dnZKDx3Rw5cd4ejcilo3Opsn/1XK9yWGxhceuwvBE0o=";
>        "fflonk-0.1.0" = "sha256-MNvlePHQdY8DiOq6w7Hc1pgn7G58GDTeghCKHJdUy7E=";
> -      "sub-tokens-0.1.0" = "sha256-GvhgZhOIX39zF+TbQWtTCgahDec4lQjH+NqamLFLUxM=";
>      };
>    };
>  
> +  buildType = "production";

Using custom build profile (https://github.com/paritytech/polkadot-sdk/blob/master/Cargo.toml#L469-L472), support for this was added in https://github.com/NixOS/nixpkgs/pull/256949.
