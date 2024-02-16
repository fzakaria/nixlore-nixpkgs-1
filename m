From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: init at 0.24.3; nixos/stash: init
Date: Fri, 16 Feb 2024 23:30:01 +0000
Message-ID: <288428.rc1493073663@nixpkgs.nixlore.dev>
In-Reply-To: <288428.rc1491727238@nixpkgs.nixlore.dev>
References: <288428@nixpkgs.nixlore.dev> <288428.rc1491727238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288428#discussion_r1493073663
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -81,6 +81,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - [systemd-lock-handler](https://git.sr.ht/~whynothugo/systemd-lock-handler/), a bridge between logind D-Bus events and systemd targets. Available as [services.systemd-lock-handler.enable](#opt-services.systemd-lock-handler.enable).
>  
> +- [stash](https://stashapp.cc/), an organizer for your porn, written in Go. Available as [services.stash.enable](#opt-services.stash.enable).

there is little to AFAIK no effort to avoid this kind of language, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/nhentai/default.nix#L32

but yes definitely if you can think of something equally warning to those not interested, and properly descriptive.. lets avoid this language lol..
