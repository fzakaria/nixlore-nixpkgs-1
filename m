From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/h2o: TLS recommendations
Date: Wed, 26 Feb 2025 03:32:18 +0000
Message-ID: <384730.rc1970849366@nixpkgs.nixlore.dev>
In-Reply-To: <384730.rc1969593685@nixpkgs.nixlore.dev>
References: <384730@nixpkgs.nixlore.dev> <384730.rc1969593685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384730#discussion_r1970849366
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/common.nix b/nixos/modules/services/web-servers/h2o/common.nix
> @@ -0,0 +1,27 @@
> [...]
> +        "modern"
> +        "intermediate"
> +        "old"
> +      ]
> +    );
> +    default = null;
> +    example = "intermediate";
> +    description = ''

Fair.
