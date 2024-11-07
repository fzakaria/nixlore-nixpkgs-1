From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zellij: 0.40.1 -> 0.41.1
Date: Thu, 07 Nov 2024 12:24:23 +0000
Message-ID: <353630.rc1832593980@nixpkgs.nixlore.dev>
In-Reply-To: <353630.rc1832512288@nixpkgs.nixlore.dev>
References: <353630@nixpkgs.nixlore.dev> <353630.rc1832512288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353630#discussion_r1832593980
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/package.nix b/pkgs/by-name/ze/zellij/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +      curl
> +      openssl
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      libiconv
> +      DiskArbitration
> +      Foundation
> +    ];

Ah right, ok, I'll do that!
