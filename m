From: "kwaa" <kwaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hatsu: init module
Date: Mon, 30 Sep 2024 14:56:53 +0000
Message-ID: <345102.rc1781300957@nixpkgs.nixlore.dev>
In-Reply-To: <345102.rc1781284609@nixpkgs.nixlore.dev>
References: <345102@nixpkgs.nixlore.dev> <345102.rc1781284609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345102#discussion_r1781300957
X-GitHub-Login: kwaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hatsu.nix b/nixos/modules/services/web-apps/hatsu.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +    package = lib.mkPackageOption pkgs "hatsu" { };
> +
> +    dataDir = lib.mkOption {
> +      type = lib.types.str;
> +      default = "/var/lib/hatsu";
> +      description = "Data directory for hatsu.";
> +    };

Fixed as `/var/lib/hatsu`
