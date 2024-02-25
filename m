From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Sun, 25 Feb 2024 17:28:18 +0000
Message-ID: <287565.rc1501863670@nixpkgs.nixlore.dev>
In-Reply-To: <287565.patch.924437f5de26@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.patch.924437f5de26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1501863670
X-GitHub-Login: szlend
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

Isn't the `settings` attrset usually used for generating configuration through `pkgs.formats`, aka [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)?
