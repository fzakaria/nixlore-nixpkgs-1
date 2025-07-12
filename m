From: "minegameYTB" <minegameYTB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deezer-enhanced: init at 1.3.0
Date: Sat, 12 Jul 2025 22:34:59 +0000
Message-ID: <424686.rc2202964916@nixpkgs.nixlore.dev>
In-Reply-To: <424686.rc2202950078@nixpkgs.nixlore.dev>
References: <424686@nixpkgs.nixlore.dev> <424686.rc2202950078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424686#discussion_r2202964916
X-GitHub-Login: minegameYTB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15310,6 +15310,8 @@ with pkgs;
>  
>    deep-translator = with python3Packages; toPythonApplication deep-translator;
>  
> +  deezer-enhanced = callPackage ../by-name/de/deezer-enhanced/package.nix { };
> +

(I'm sorry if this is a stupid question (since it's my first contribution here)) but why remove the package from all-packages ?
