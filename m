From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dsym: init at 1.0.3
Date: Wed, 02 Jul 2025 13:07:13 +0000
Message-ID: <419494.rc2180022334@nixpkgs.nixlore.dev>
In-Reply-To: <419494.rc2173794789@nixpkgs.nixlore.dev>
References: <419494@nixpkgs.nixlore.dev> <419494.rc2173794789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419494#discussion_r2180022334
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -50,7 +50,9 @@
>  
>  [dwl](https://codeberg.org/dwl/dwl), a compact, hackable compositor for Wayland based on wlroots. Available as [programs.dwl](#opt-programs.dwl.enable).
>  
> -- [mautrix-discord](https://github.com/mautrix/discord), a Matrix-Discord puppeting/relay bridge. Available as [services.mautrix-discord](#opt-services.mautrix-discord.enable).
> +[mautrix-discord](https://github.com/mautrix/discord), a Matrix-Discord puppeting/relay bridge. Available as [services.mautrix-discord](#opt-services.mautrix-discord.enable).
> +
> +[dsym](https://github.com/nerdbude/dsym), a small lightweight dotfile manager written in Python. Available as [programs.dsym](#opt-programs.dsym.enable).

You duplicated the dsym entry. Delete the extra one and make Mautrix a list item too
