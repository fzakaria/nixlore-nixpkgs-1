From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Fri, 21 Feb 2025 15:12:19 +0000
Message-ID: <383648.rc1965658258@nixpkgs.nixlore.dev>
In-Reply-To: <383648.rc1965531690@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev> <383648.rc1965531690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#discussion_r1965658258
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15543,7 +15543,7 @@ with pkgs;
>    };
>  
>    openvscode-server = callPackage ../servers/openvscode-server {
> -    nodejs = nodejs_18;
> +    nodejs = nodejs_22;

this version of openvscode-server has a documented range of acceptable nodejs versions of 20 <= v <= 22

I guess we could remove the pin and let it fail. **EDIT** should we?
