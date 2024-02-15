From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Thu, 15 Feb 2024 15:15:29 +0000
Message-ID: <288443.rc1491174233@nixpkgs.nixlore.dev>
In-Reply-To: <288443.rc1490278026@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev> <288443.rc1490278026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#discussion_r1491174233
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/broadcast-box.nix b/nixos/modules/services/video/broadcast-box.nix
> @@ -0,0 +1,189 @@
> [...]
> +
> +    ssl.key = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = mdDoc ''
> +        Path to the SSL key for Broadcast Box's HTTP server.
> +      '';
> +    };

That's a good idea, I'll group them under `https` along with the `redirect` option.
