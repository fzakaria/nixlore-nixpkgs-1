From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eza: 0.20.19 -> 0.20.20
Date: Sat, 08 Feb 2025 16:02:15 +0000
Message-ID: <380012.rc1947857687@nixpkgs.nixlore.dev>
In-Reply-To: <380012.patch.6f7b63856fa0@nixpkgs.nixlore.dev>
References: <380012@nixpkgs.nixlore.dev> <380012.patch.6f7b63856fa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380012#discussion_r1947857687
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ez/eza/package.nix b/pkgs/by-name/ez/eza/package.nix
> @@ -15,17 +15,17 @@
> [...]
>    pname = "eza";
> -  version = "0.20.19";
> +  version = "0.20.20";
>  
>    src = fetchFromGitHub {
>      owner = "eza-community";
>      repo = "eza";
>      rev = "v${version}";

use tag please
