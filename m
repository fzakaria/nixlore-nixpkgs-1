From: "jervw" <jervw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpls: init at 0.12.0
Date: Thu, 13 Feb 2025 13:02:32 +0000
Message-ID: <381544.rc1954456240@nixpkgs.nixlore.dev>
In-Reply-To: <381544.rc1953639675@nixpkgs.nixlore.dev>
References: <381544@nixpkgs.nixlore.dev> <381544.rc1953639675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381544#discussion_r1954456240
X-GitHub-Login: jervw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpls/package.nix b/pkgs/by-name/mp/mpls/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X github.com/mhersson/mpls/cmd.Version=${version}"
> +    "-X github.com/mhersson/mpls/internal/mpls.Version=${version}"
> +  ];
> +
> +  doCheck = false;
> +

Added in [#73a8b6c](https://github.com/NixOS/nixpkgs/pull/381544/commits/73a8b6cfbfb620fe0d38c313ebe65b16b1613ec9)
