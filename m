From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] froide: init at 0-unstable-2024-11-22
Date: Thu, 14 Nov 2024 15:40:40 +0000
Message-ID: <355835.rc1842443464@nixpkgs.nixlore.dev>
In-Reply-To: <355835.r2436449337@nixpkgs.nixlore.dev>
References: <355835@nixpkgs.nixlore.dev> <355835.r2436449337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355835#discussion_r1842443464
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/froide.nix b/nixos/modules/services/web-apps/froide.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +  cfg = config.services.froide;
> +  format = pkgs.formats.toml { };
> +
> +in {
> +  options.services.froide = {
> +
> +    enable = lib.mkEnableOption "Gouvernment planer web app Govplan";

User-facing documentation should be (unfortunately) in English
