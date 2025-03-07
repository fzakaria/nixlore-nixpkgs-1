From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-of-theseus: init at unstable-2023-11-25
Date: Fri, 07 Mar 2025 23:43:17 +0000
Message-ID: <386169.rc1985849734@nixpkgs.nixlore.dev>
In-Reply-To: <386169.patch.e41382f92d99@nixpkgs.nixlore.dev>
References: <386169@nixpkgs.nixlore.dev> <386169.patch.e41382f92d99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386169#discussion_r1985849734
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-of-theseus/package.nix b/pkgs/by-name/gi/git-of-theseus/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    gitpython
> +    numpy
> +    tqdm
> +    wcmatch
> +    pygments
> +    matplotlib
> +  ];
> +

add pytestCheckHook or import check?
