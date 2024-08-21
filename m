From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi: cleanup wrapper
Date: Wed, 21 Aug 2024 14:51:57 +0000
Message-ID: <332274.rc1725201783@nixpkgs.nixlore.dev>
In-Reply-To: <332274.rc1724961732@nixpkgs.nixlore.dev>
References: <332274@nixpkgs.nixlore.dev> <332274.rc1724961732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332274#discussion_r1725201783
X-GitHub-Login: eclairevoyant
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

I guess it works, but it's using a pattern I've never personally observed in nixpkgs. If nixpkgs used the module system this would be a lot easier to do...
