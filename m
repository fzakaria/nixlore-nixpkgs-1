From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crossplane-cli: init at 1.14.3
Date: Sat, 04 Nov 2023 05:37:52 +0000
Message-ID: <265354.rc1382338200@nixpkgs.nixlore.dev>
In-Reply-To: <265354.r1713710712@nixpkgs.nixlore.dev>
References: <265354@nixpkgs.nixlore.dev> <265354.r1713710712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265354#discussion_r1382338200
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4936,6 +4936,8 @@ with pkgs;
>  
>    crossplane = with python3Packages; toPythonApplication crossplane;
>  
> +  crossplane-cli = callPackage ../applications/networking/cluster/crossplane-cli { };

pleasemove the package to `pkgs/by-name` and remove this line
