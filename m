From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grist-core: init at 1.1.13
Date: Mon, 22 Apr 2024 12:21:20 +0000
Message-ID: <305019.rc1574662529@nixpkgs.nixlore.dev>
In-Reply-To: <305019.rc1574601234@nixpkgs.nixlore.dev>
References: <305019@nixpkgs.nixlore.dev> <305019.rc1574601234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305019#discussion_r1574662529
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grist-core.nix b/nixos/modules/services/web-apps/grist-core.nix
> @@ -0,0 +1,167 @@
> [...]
> +      TYPEORM_DATABASE = mkDefault "/var/lib/grist-core/db.sqlite";
> +    };
> +
> +    users.users = mkIf (cfg.user == "grist-core") {
> +      grist-core = {
> +        description = "Grist Core Service";
> +        home = "/var/lib/grist-core";
> +        useDefaultShell = true;

Nop, fixed.
