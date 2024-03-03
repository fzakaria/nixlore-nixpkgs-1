From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Sun, 03 Mar 2024 08:51:10 +0000
Message-ID: <287565.rc1510216850@nixpkgs.nixlore.dev>
In-Reply-To: <287565.rc1501863670@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.rc1501863670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1510216850
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pingvin-share.nix b/nixos/modules/services/web-apps/pingvin-share.nix
> @@ -0,0 +1,208 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = mdDoc ''
> +          Whether to open the firewall for the port in {option}`services.pingvin-share.frontend.port`.
> +        '';
> +      };
> +
> +      settings = {

I checked other services and indeed `settings` (or `config`) does not seem necessary at all so I moved these options to the upper level
