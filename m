From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sat, 28 Jun 2025 18:23:52 +0000
Message-ID: <416148.rc2173481356@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2172156979@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2172156979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2173481356
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,617 @@
> [...]
> +      dashboardDomain = lib.mkOption {
> +        type = lib.types.str;
> +        default = "pangolin.${cfg.baseDomain}";
> +        defaultText = "pangolin.\${config.services.pangolin.baseDomain}";
> +        description = ''
> +          The domain where the application will be hosted. This is used for many things, including generating links. You can run Pangolin on a subdomain or root domain. Do not prefix with http or https.
> +        '';
> +        example = "pangolin.example.com";

good one
