From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Sat, 26 Apr 2025 16:17:38 +0000
Message-ID: <392804.rc2061450033@nixpkgs.nixlore.dev>
In-Reply-To: <392804.patch.0b504d027a80@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev> <392804.patch.0b504d027a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#discussion_r2061450033
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
> @@ -282,8 +318,7 @@ in
>        programs.dconf.enable = true;
>        security.polkit.enable = true;
>        services.accounts-daemon.enable = true;
> -      services.dleyna-renderer.enable = mkDefault true;
> -      services.dleyna-server.enable = mkDefault true;
> +      services.dleyna.enable = mkDefault true;

Seems unrelated? Maybe a git conflict resolution error?
