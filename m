From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vlagent: init at 1.25.0
Date: Mon, 14 Jul 2025 17:56:28 +0000
Message-ID: <424934.rc2205498850@nixpkgs.nixlore.dev>
In-Reply-To: <424934.rc2203550845@nixpkgs.nixlore.dev>
References: <424934@nixpkgs.nixlore.dev> <424934.rc2203550845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424934#discussion_r2205498850
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vlagent.nix b/nixos/modules/services/monitoring/vlagent.nix
> @@ -0,0 +1,110 @@
> [...]
> +}:
> +
> +let
> +  cfg = config.services.vlagent;
> +
> +  startCLIList =
> +    [
> +      "${cfg.package}/bin/vlagent"

updated, tho i have placed it in extra `()` as it looked strange otherwise with nixfmt.
