From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux-sessionizer: 0.3.2 -> 0.4.0-unstable-2024-02-06
Date: Wed, 07 Feb 2024 18:33:08 +0000
Message-ID: <287038.rc1481919309@nixpkgs.nixlore.dev>
In-Reply-To: <287038.patch.f4d5a7ba63d7@nixpkgs.nixlore.dev>
References: <287038@nixpkgs.nixlore.dev> <287038.patch.f4d5a7ba63d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287038#discussion_r1481919309
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
> @@ -19,16 +19,18 @@ in rustPlatform.buildRustPackage {
> [...]
> -  cargoHash = "sha256-ZOWoUBna8U0A/sYwXMf4Z7Vi+KqM7VinWhmtO8Q0HtU=";
> +  cargoHash = "sha256-OFqxZu/It1j+MihN2Mb6yNBf90AZk7PVL82ml2jjjQo=";
>  
>    passthru.tests.version = testers.testVersion {
>      package = tmux-sessionizer;
>    };
>  
> +  OPENSSL_NO_VENDOR = 1;

suggestion: add a comment about why this is necessary :smile:
