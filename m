From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] outfly: init at v0.14.0
Date: Wed, 23 Oct 2024 08:21:44 +0000
Message-ID: <337116.rc1812163959@nixpkgs.nixlore.dev>
In-Reply-To: <337116.patch.19cc9e9ad205@nixpkgs.nixlore.dev>
References: <337116@nixpkgs.nixlore.dev> <337116.patch.19cc9e9ad205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337116#discussion_r1812163959
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +      cc-by-sa-20
> +      cc-by-sa-30
> +      cc0
> +      gpl3
> +      ofl
> +      publicDomain
> +    ];
> +    platforms = lib.platforms.linux;

If this only builds on Linux then the platform conditionals shouldn’t be necessary. OTOH, `lib.platforms.unix` may make more sense – even if there’s no macOS support, I expect it would probably work fine on FreeBSD in theory?
