From: "krovuxdev" <krovuxdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] eww: 0.5.0 -> 0.6.0; other cleanup
Date: Thu, 25 Apr 2024 05:40:20 +0000
Message-ID: <305784.rc1578897539@nixpkgs.nixlore.dev>
In-Reply-To: <305784.rc1578852349@nixpkgs.nixlore.dev>
References: <305784@nixpkgs.nixlore.dev> <305784.rc1578852349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305784#discussion_r1578897539
X-GitHub-Login: krovuxdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ew/eww/package.nix b/pkgs/by-name/ew/eww/package.nix
> @@ -7,24 +7,30 @@
> [...]
> +  version = "0.6.0";
>  
>    src = fetchFromGitHub {
>      owner = "elkowar";
>      repo = "eww";
> -    rev = "v${version}";
> -    hash = "sha256-HBBz1NDtj2TnDK5ghDLRrAOwHXDZlzclvVscYnmKGck=";
> +    rev = "refs/tags/v${version}";

 with `refs/tags` will work but also without `refs/tags` the same, but as you saw the previous eww commits did not have that `refs/tags` and it works fine. 
so please. if your reason with `refs/tags` is ok.
