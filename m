From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.0.26 -> 0.27.0
Date: Fri, 31 Jan 2025 09:48:29 +0000
Message-ID: <378176.rc1936963379@nixpkgs.nixlore.dev>
In-Reply-To: <378176.patch.01f9ddad8e1a@nixpkgs.nixlore.dev>
References: <378176@nixpkgs.nixlore.dev> <378176.patch.01f9ddad8e1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378176#discussion_r1936963379
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
> @@ -35,33 +35,20 @@
> [...]
> -  version = "0.0.26";
> +  version = "0.27.0";
>  
>    src = fetchurl {
> -    url = "http://releases.wildfiregames.com/0ad-${version}-alpha-unix-build.tar.xz";
> -    sha256 = "Lhxt9+MxLnfF+CeIZkz/w6eNO/YGBsAAOSdeHRPA7ks=";
> +    url = "http://releases.wildfiregames.com/0ad-${version}-unix-build.tar.xz";
> +    sha256 = "qpSFcAl1DV9h2/AWvBUOO9y9s6zfyK0gtzq4tD6aG6Y=";

Same here: 
```suggestion
    hash = "sha256-qpSFcAl1DV9h2/AWvBUOO9y9s6zfyK0gtzq4tD6aG6Y=";
```
