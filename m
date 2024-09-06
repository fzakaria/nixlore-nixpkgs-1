From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Fri, 06 Sep 2024 11:25:07 +0000
Message-ID: <279011.rc1746960845@nixpkgs.nixlore.dev>
In-Reply-To: <279011.rc1746879832@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.rc1746879832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1746960845
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -0,0 +1,253 @@
> [...]
> +        "info"
> +        "warning"
> +        "error"
> +      ];
> +      default = "info";
> +    };
> +
> +    settings = lib.mkOption rec {

make sense, I'll be grateful for a patch, thank-you!
