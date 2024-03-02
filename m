From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Sat, 02 Mar 2024 00:35:32 +0000
Message-ID: <287565.rc1509755137@nixpkgs.nixlore.dev>
In-Reply-To: <287565.rc1501863670@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.rc1501863670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1509755137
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

Yeah I don't really see any official guidance on this, but doing a quick search through the source, almost all `settings` are based on `pkgs.formats` and that's been my experience using NixOS as well.

Personally I would move these to the upper level. But I don't really have a strong opinion on this either. From my pov it's not a blocker. Maybe @SuperSandro2000 can chime in.
