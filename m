From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] present-cli: 0.2.2 -> 0.2.3
Date: Fri, 14 Feb 2025 21:24:52 +0000
Message-ID: <382112.rc1956735647@nixpkgs.nixlore.dev>
In-Reply-To: <382112.patch.9da02a42615d@nixpkgs.nixlore.dev>
References: <382112@nixpkgs.nixlore.dev> <382112.patch.9da02a42615d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382112#discussion_r1956735647
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/present-cli/package.nix b/pkgs/by-name/pr/present-cli/package.nix
> @@ -6,17 +6,17 @@
> [...]
> +  version = "0.2.3";
>  
>    src = fetchFromGitHub {
>      owner = "terror";
>      repo = pname;
> -    rev = version;
> -    sha256 = "+kCHe84ikdCLd7j5YwP2j3xz+XTzzo/kLy+b9YUFDnI=";
> +    rev = "43c10253dc31038614eba5824588dbf2716212d6A";

Why not using the tag?
