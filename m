From: "StealthBadger747" <StealthBadger747@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Wed, 26 Nov 2025 21:41:07 +0000
Message-ID: <398667.rc2566557840@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2566370156@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2566370156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2566557840
X-GitHub-Login: StealthBadger747
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -0,0 +1,439 @@
> [...]
> +                public_url = mkOption {
> +                  type = types.nullOr types.str;
> +                  default = null;
> +                  description = "Public URL if different. This affects certain parts of the web UI.";
> +                  example = "https://headscale.example.com";
> +                };
> +
> +                config_path = mkOption {

Good idea, but I'd rather get this in without modifying headscale first.
