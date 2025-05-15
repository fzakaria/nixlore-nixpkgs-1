From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrcget: use cargo-tauri.hook
Date: Thu, 15 May 2025 17:51:19 +0000
Message-ID: <407144.rc2091700111@nixpkgs.nixlore.dev>
In-Reply-To: <407144.rc2090538067@nixpkgs.nixlore.dev>
References: <407144@nixpkgs.nixlore.dev> <407144.rc2090538067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407144#discussion_r2091700111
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

> I could add ln -s $out/bin/LRCGET $out/bin/lrcget
to make an alias, though, if you want me to.

no, we can go with the caps as it's a requirement, and leave the aliasesing for the user then
