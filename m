From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-cli: init at 0.2.2
Date: Sun, 22 Sep 2024 18:45:38 +0000
Message-ID: <343618.rc1770612372@nixpkgs.nixlore.dev>
In-Reply-To: <343618.rc1769698063@nixpkgs.nixlore.dev>
References: <343618@nixpkgs.nixlore.dev> <343618.rc1769698063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343618#discussion_r1770612372
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-cli/package.nix b/pkgs/by-name/en/ente-cli/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      "armv7a-linux"
> +      "i686-linux"
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +      "i686-windows"
> +      "x86_64-windows"
> +    ];

I removed meta.platforms and added a simple unittest calling "ente-cli version" :+1:
