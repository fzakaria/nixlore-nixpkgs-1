From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] owmods-cli: Add mono wrap and fix man pages install
Date: Wed, 20 Mar 2024 10:05:02 +0000
Message-ID: <294409.rc1531802704@nixpkgs.nixlore.dev>
In-Reply-To: <294409@nixpkgs.nixlore.dev>
References: <294409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294409#discussion_r1531802704
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/owmods-cli/default.nix b/pkgs/games/owmods-cli/default.nix
> @@ -57,7 +64,7 @@ rustPlatform.buildRustPackage rec {
>      downloadPage = "https://github.com/ow-mods/ow-mod-man/releases/tag/cli_v${version}";
>      changelog = "https://github.com/ow-mods/ow-mod-man/releases/tag/cli_v${version}";
>      mainProgram = "owmods";
> -    license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ locochoco ];
> +    license = licenses.gpl3;

`licenses.gpl3` is deprecated, please revert this change.
