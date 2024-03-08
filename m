From: "nickgerace" <nickgerace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-test-collector-rust: 0.1.0 -> 0.1.3
Date: Fri, 08 Mar 2024 20:12:32 +0000
Message-ID: <294343.rc1518247613@nixpkgs.nixlore.dev>
In-Reply-To: <294343.patch.2279937add63@nixpkgs.nixlore.dev>
References: <294343@nixpkgs.nixlore.dev> <294343.patch.2279937add63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294343#discussion_r1518247613
X-GitHub-Login: nickgerace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/buildkite-test-collector-rust/default.nix b/pkgs/development/tools/continuous-integration/buildkite-test-collector-rust/default.nix
> @@ -3,24 +3,27 @@
> [...]
>    buildInputs = lib.optionals stdenv.isDarwin [
>      Security
>    ];
>  
> -  cargoSha256 = "sha256-qfJ0ROi0S0mmPl6kKrW3dp3VLjYqK+sBVj+iKDNTjyM=";
> +  cargoSha256 = "sha256-OeuP/xkmwPOSSjd9hHvtYpOutjiXEn2BWoDQMgqmf6I=";
> +
> +  passthru.updateScript = nix-update-script { };

Auto-updates for the future
