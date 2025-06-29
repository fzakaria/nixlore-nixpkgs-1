From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sun, 29 Jun 2025 12:06:41 +0000
Message-ID: <416148.rc2173736428@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2172119617@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2172119617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2173736428
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,617 @@
> [...]
> +        description = ''
> +          Additional attributes to be merged with the configuration options and written to Pangolin's config.yml file.
> +        '';
> +        example = {
> +          app = {
> +            save_logs = true;
> +          };
> +          domains.domain1 = {

jumped the gun on this one, looks like upstream hardcodes this :(
https://github.com/fosrl/pangolin/blob/2f5579b070b30f29d91949e04e1aeb5a8929ee0c/server/setup/scriptsSqlite/1.0.0-beta15.ts
