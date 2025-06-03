From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dpkg: 1.22.11 -> 1.22.19
Date: Tue, 03 Jun 2025 13:19:06 +0000
Message-ID: <370245.rc2123787456@nixpkgs.nixlore.dev>
In-Reply-To: <370245.patch.2808d7ffafc3@nixpkgs.nixlore.dev>
References: <370245@nixpkgs.nixlore.dev> <370245.patch.2808d7ffafc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370245#discussion_r2123787456
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dpkg/package.nix b/pkgs/by-name/dp/dpkg/package.nix
> @@ -19,12 +19,12 @@
> [...]
> -  version = "1.22.11";
> +  version = "1.22.19";
>  
>    src = fetchgit {
>      url = "https://git.launchpad.net/ubuntu/+source/dpkg";
>      rev = "applied/${version}";
> -    hash = "sha256-mKyS0lPTG3ROcw8AhB4IdjNjvZK2YTGV9pbpjz/OLAc=";
> +    hash = "sha256-lSuq5VqBj5yKusZaT50sOf82/wd2FeS4g2ILaZT0HPM=";

Looks like this hash is not reproducible on darwin.
