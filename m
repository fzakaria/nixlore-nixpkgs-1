From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 12:07:59 +0000
Message-ID: <355785.rc1842112382@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1842010558@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1842010558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842112382
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/porn-vault.nix b/nixos/modules/services/web-apps/porn-vault.nix
> @@ -0,0 +1,269 @@
> [...]
> +              izzyPort = 8000;
> +              imagemagick = {
> +                convertPath = "convert";
> +                montagePath = "montage";
> +                identifyPath = "identify";
> +              };
> +            };
> +            import = {

Perhaps that could be turned into an example then, so users know all available options, and then a more minimal config could be set as default?

I’d need to do some trial and error in order to see how minimal the config can be without PV failing to run tho, never tried that
