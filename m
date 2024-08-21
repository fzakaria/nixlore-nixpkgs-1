From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi: cleanup wrapper
Date: Wed, 21 Aug 2024 14:12:59 +0000
Message-ID: <332274.rc1725130658@nixpkgs.nixlore.dev>
In-Reply-To: <332274.rc1724961732@nixpkgs.nixlore.dev>
References: <332274@nixpkgs.nixlore.dev> <332274.rc1724961732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332274#discussion_r1725130658
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/package.nix b/pkgs/by-name/ya/yazi/package.nix
> @@ -4,25 +4,13 @@
> [...]
> -    fd
> -    ripgrep
> -    fzf
> -    zoxide
> -    imagemagick
> -    chafa
> -  ],
> +  runtimeDeps ? (ps: ps),

I think it makes it easier to substitute or add a dep on top of the default deps, which as far as I can tell wasn't possible before?
