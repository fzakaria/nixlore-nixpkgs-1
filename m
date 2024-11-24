From: "znd4" <znd4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.12.6 -> 2.13.1; add fish completions
Date: Sun, 24 Nov 2024 01:57:44 +0000
Message-ID: <358264.rc1855327857@nixpkgs.nixlore.dev>
In-Reply-To: <358264.rc1855264041@nixpkgs.nixlore.dev>
References: <358264@nixpkgs.nixlore.dev> <358264.rc1855264041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358264#discussion_r1855327857
X-GitHub-Login: znd4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
> @@ -2,17 +2,17 @@
>  
>  buildGoModule rec {
>    pname = "argocd";
> -  version = "2.12.6";
> +  version = "2.13.1";

mmkay, fixed!
