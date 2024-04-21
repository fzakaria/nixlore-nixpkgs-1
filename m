From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stirling-pdf: init module
Date: Sun, 21 Apr 2024 12:59:53 +0000
Message-ID: <305307.rc1573745034@nixpkgs.nixlore.dev>
In-Reply-To: <305307.patch.c372b264eadd@nixpkgs.nixlore.dev>
References: <305307@nixpkgs.nixlore.dev> <305307.patch.c372b264eadd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305307#discussion_r1573745034
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
> @@ -0,0 +1,168 @@
> [...]
> +    package = mkPackageOption pkgs "stirling-pdf" { };
> +
> +    domain = mkOption {
> +      type = str;
> +      description = ''
> +        The domain for the application.
> +      '';
> +    };

As this seems to be only used by nginx, could you move it next to the nginx option and expand the description, that this is only necessary if you use nginx.
