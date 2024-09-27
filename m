From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lavalink: init at 4.0.8; nixos/lavalink: init
Date: Fri, 27 Sep 2024 09:08:41 +0000
Message-ID: <344687.rc1778294324@nixpkgs.nixlore.dev>
In-Reply-To: <344687.patch.8204df50e696@nixpkgs.nixlore.dev>
References: <344687@nixpkgs.nixlore.dev> <344687.patch.8204df50e696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344687#discussion_r1778294324
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/lavalink.nix b/nixos/modules/services/audio/lavalink.nix
> @@ -0,0 +1,382 @@
> [...]
> +
> +let
> +  cfg = config.services.lavalink;
> +
> +  format = pkgs.formats.yaml { };
> +in
> +
> +with lib;

avoid `with lib;`
