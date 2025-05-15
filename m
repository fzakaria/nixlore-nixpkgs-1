From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrcget: use cargo-tauri.hook
Date: Thu, 15 May 2025 07:57:55 +0000
Message-ID: <407144.rc2090538067@nixpkgs.nixlore.dev>
In-Reply-To: <407144.patch.9887ab90ba45@nixpkgs.nixlore.dev>
References: <407144@nixpkgs.nixlore.dev> <407144.patch.9887ab90ba45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407144#discussion_r2090538067
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
> @@ -112,7 +111,7 @@ rustPlatform.buildRustPackage rec {
>        anas
>        Scrumplex
>      ];
> -    mainProgram = "lrcget";
> +    mainProgram = "LRCGET";

I am not sure if the package names are case-sensitive in Nix, but if they are, that would be a breaking change. Is that necessary?
