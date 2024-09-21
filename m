From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_4_19: drop
Date: Sat, 21 Sep 2024 14:23:40 +0000
Message-ID: <343283.rc1769582620@nixpkgs.nixlore.dev>
In-Reply-To: <343283.rc1769527464@nixpkgs.nixlore.dev>
References: <343283@nixpkgs.nixlore.dev> <343283.rc1769527464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343283#discussion_r1769582620
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -297,9 +279,10 @@ in {
> [...]
>  
> -    linux_5_18_hardened = throw "linux 5.18 was removed because it has reached its end of life upstream";
> -    linux_5_19_hardened = throw "linux 5.19 was removed because it has reached its end of life upstream";
> -    linux_6_0_hardened = throw "linux 6.0 was removed because it has reached its end of life upstream";
> +    linux_4_14_hardened = throw "linux 4.14 was removed because it will reach its end of life within 23.11";
> +    linux_4_19_hardened = throw "linux 4.19 was removed because it will reach its end of life within 24.11";
> +    linux_6_4_hardened = throw "linux 6.4 was removed because it has reached its end of life upstream";
> +    linux_6_5_hardened = throw "linux 6.5 was removed because it has reached its end of life upstream";

aparently, normalised between hardened and upstream aliases but also hardened hasn't been updated in a while
