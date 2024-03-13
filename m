From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.32.2 -> 0.33.0
Date: Wed, 13 Mar 2024 11:22:12 +0000
Message-ID: <295539.rc1523042855@nixpkgs.nixlore.dev>
In-Reply-To: <295539.patch.af89ee5b6813@nixpkgs.nixlore.dev>
References: <295539@nixpkgs.nixlore.dev> <295539.patch.af89ee5b6813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295539#discussion_r1523042855
X-GitHub-Login: adamcstephens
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

Why change from the default go? I don't see anything about this in the release notes.
