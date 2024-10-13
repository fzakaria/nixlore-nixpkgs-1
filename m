From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 8.0.3 -> 9.0.0
Date: Sun, 13 Oct 2024 21:30:04 +0000
Message-ID: <346873.rc1798588293@nixpkgs.nixlore.dev>
In-Reply-To: <346873.rc1798556598@nixpkgs.nixlore.dev>
References: <346873@nixpkgs.nixlore.dev> <346873.rc1798556598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346873#discussion_r1798588293
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -42,6 +42,8 @@
>    Users can use it by `services.displayManager.ly.enable` and config it by
>    `services.displayManager.ly.settings` to generate `/etc/ly/config.ini`
>  
> +- `forgejo` has been upgraded to version 9.0, see the [release notes](https://codeberg.org/forgejo/forgejo/milestone/7235).

I agree it's probably worth moving to the Backward Incompat section.

Maybe something like

> `services.foregejo.package` now defaults to `forgejo-lts`, the Long Term Support version of Forgejo. The latest version can be selected by setting `services.forejo.package = pkgs.forgejo`, with the understanding that this package could have breaking changes during the life of a stable NixOS release.
