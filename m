From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] srcOnly: Some improvements
Date: Mon, 30 Sep 2024 14:58:20 +0000
Message-ID: <345198.rc1781303240@nixpkgs.nixlore.dev>
In-Reply-To: <345198.patch.2402f64fe949@nixpkgs.nixlore.dev>
References: <345198@nixpkgs.nixlore.dev> <345198.patch.2402f64fe949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345198#discussion_r1781303240
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -38,6 +38,8 @@
>    Users can use it by `services.displayManager.ly.enable` and config it by
>    `services.displayManager.ly.settings` to generate `/etc/ly/config.ini`
>  
> +- `srcOnly` was rewritten to be more readable, have additional warnings in the event that something is probably wrong, use the `stdenv` provided by the derivation, and Noogle-compatible documentation was added.

I'd drop the release notes, but I don't care enough to insist. Based on what's above and below this note, this is in some different class than NixOS module updates.
