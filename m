From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Sat, 23 Mar 2024 17:28:23 +0000
Message-ID: <287565.rc1536665870@nixpkgs.nixlore.dev>
In-Reply-To: <287565.rc1501863670@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.rc1501863670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1536665870
X-GitHub-Login: SuperSandro2000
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

settings should be rfc42 style freeform settings. Moving all options one level up is a good fix for this.
