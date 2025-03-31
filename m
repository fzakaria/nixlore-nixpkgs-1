From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyssim: 0.6 -> 0.7
Date: Mon, 31 Mar 2025 13:33:50 +0000
Message-ID: <383992.rc2021058042@nixpkgs.nixlore.dev>
In-Reply-To: <383992.rc2017642021@nixpkgs.nixlore.dev>
References: <383992@nixpkgs.nixlore.dev> <383992.rc2017642021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383992#discussion_r2021058042
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyssim/default.nix b/pkgs/development/python-modules/pyssim/default.nix
> @@ -5,41 +5,39 @@
> [...]
>      pillow
> +    pywavelets
>    ];
>  
>    # PyPI tarball doesn't contain test images so let's use GitHub
>    src = fetchFromGitHub {
>      owner = "jterrace";
>      repo = pname;

I will let the owner of the package to clean this up.
