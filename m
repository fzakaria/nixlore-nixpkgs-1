From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] objection init at 1.11.0
Date: Thu, 25 Jan 2024 14:53:22 +0000
Message-ID: <283590.rc1466493167@nixpkgs.nixlore.dev>
In-Reply-To: <283590.patch.2a71a1579048@nixpkgs.nixlore.dev>
References: <283590@nixpkgs.nixlore.dev> <283590.patch.2a71a1579048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283590#discussion_r1466493167
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objection/package.nix b/pkgs/by-name/ob/objection/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    pygments
> +    setuptools
> +
> +    frida-tools
> +    litecli
> +  ];
> +
> +  # i can't figure out how to fix tests

What errors do you see?
