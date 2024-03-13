From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.32.2 -> 0.33.0
Date: Wed, 13 Mar 2024 13:29:36 +0000
Message-ID: <295539.rc1523264385@nixpkgs.nixlore.dev>
In-Reply-To: <295539.rc1523042855@nixpkgs.nixlore.dev>
References: <295539@nixpkgs.nixlore.dev> <295539.rc1523042855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295539#discussion_r1523264385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -18,37 +18,39 @@
> [...]
>  , zlib
> +, simde
>  , bashInteractive
>  , zsh
>  , fish
>  , nixosTests
> -, go
> +, go_1_22

https://github.com/kovidgoyal/kitty/blob/v0.33.0/go.mod#L3
