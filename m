From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Fri, 15 Nov 2024 14:25:24 +0000
Message-ID: <355785.rc1843909209@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1842010558@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1842010558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1843909209
X-GitHub-Login: justinas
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

While most NixOS modules are a single `.nix` file, it shouldn't be a problem to create a folder like `services/web-apps/porn-vault` with a `default.nix`, see e.g. [nginx](https://github.com/NixOS/nixpkgs/tree/3c72477b3e344966c01fa177e187b683d6f2021d/nixos/modules/services/web-servers/nginx).
