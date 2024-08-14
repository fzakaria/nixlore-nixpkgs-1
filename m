From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Wed, 14 Aug 2024 08:10:07 +0000
Message-ID: <334482.rc1716489319@nixpkgs.nixlore.dev>
In-Reply-To: <334482.patch.455b9ab10e42@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.patch.455b9ab10e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1716489319
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,304 @@
> [...]
> +      };
> +    };
> +
> +    userAgent = mkOption {
> +      type = types.str;
> +      example = "my pr-tracker";
> +
> +      default = "pr-tracker by alyssais";

Please no default here — there's no default in pr-tracker for a reason, and the reason is that it should be clear whose pr-tracker instance it is.
