From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprshell: 3.3.2 -> 4.1.1 from hyprswitch
Date: Mon, 02 Jun 2025 23:26:33 +0000
Message-ID: <412775.rc2122327313@nixpkgs.nixlore.dev>
In-Reply-To: <412775.patch.c27ca7e237f6@nixpkgs.nixlore.dev>
References: <412775@nixpkgs.nixlore.dev> <412775.patch.c27ca7e237f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412775#discussion_r2122327313
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -881,6 +881,7 @@ mapAliases {
>    hyenae = throw "hyenae has been removed because it fails to build and was unmaintained for 15 years"; # Added 2025-04-04
>    hyprgui = throw "hyprgui has been removed as the repository is deleted"; # Added 2024-12-27
>    hyprlauncher = throw "hyprlauncher has been removed as the repository is deleted"; # Added 2024-12-27
> +  hyprswitch = throw "hyprswitch has been renamed to hyprshell"; # Added 2025-06-01

Note for reviewers: erroring instead of aliasing works here since the binary name changed
