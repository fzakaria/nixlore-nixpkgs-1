From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Fri, 11 Oct 2024 09:47:05 +0000
Message-ID: <334482.rc1796713748@nixpkgs.nixlore.dev>
In-Reply-To: <334482.rc1795815312@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.rc1795815312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1796713748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,315 @@
> [...]
> +          How often to fetch nixpkgs if `cfg.nixpkgsClone.managedByModule` is true.
> +        '';
> +      };
> +    };
> +
> +    userAgent = mkOption {
> +      type = types.str;
> +      example = "my pr-tracker";

Then we need to properly write this into the description. I would have set that option to probably banana or so because it is not obvious why I should set this.
