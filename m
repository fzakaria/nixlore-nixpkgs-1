From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 19:09:03 +0000
Message-ID: <355785.rc1842760752@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1842010558@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1842010558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842760752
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

I see. But wouldn’t that be (even) more convoluted than the current way? 🤔
