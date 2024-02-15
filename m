From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Thu, 15 Feb 2024 15:14:25 +0000
Message-ID: <288443.rc1491172690@nixpkgs.nixlore.dev>
In-Reply-To: <288443.rc1490276172@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev> <288443.rc1490276172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#discussion_r1491172690
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/broadcast-box.nix b/nixos/modules/services/video/broadcast-box.nix
> @@ -0,0 +1,189 @@
> [...]
> +    };
> +
> +    autoStart = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = mdDoc ''
> +        Whether Broadcast Box should be started automatically.
> +      '';

Auto start is just a personal thing. On some hosts I like to automatically run services on boot whilst on others I like to start/stop manually. I don't feel strongly about it so I'll remove it (it's easy functionality for users to add themselves anyway).
