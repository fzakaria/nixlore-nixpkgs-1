From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tparted: init at 2025-01-24
Date: Wed, 05 Feb 2025 23:02:47 +0000
Message-ID: <379607.rc1943792749@nixpkgs.nixlore.dev>
In-Reply-To: <379607.patch.26bd2949967e@nixpkgs.nixlore.dev>
References: <379607@nixpkgs.nixlore.dev> <379607.patch.26bd2949967e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379607#discussion_r1943792749
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tparted/package.nix b/pkgs/by-name/tp/tparted/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    f2fs-tools
> +  ];
> +
> +  unpackPhase = ''
> +    tar xf $src
> +  '';
> +
> +  installPhase = ''

add runHook {pre,post}Install
