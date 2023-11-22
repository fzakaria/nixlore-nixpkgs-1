From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: 3.23.3 -> 3.23.8
Date: Wed, 22 Nov 2023 00:46:47 +0000
Message-ID: <269006.rc1401375595@nixpkgs.nixlore.dev>
In-Reply-To: <269006.patch.eff5176f704d@nixpkgs.nixlore.dev>
References: <269006@nixpkgs.nixlore.dev> <269006.patch.eff5176f704d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269006#discussion_r1401375595
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
> @@ -14,16 +14,16 @@
> [...]
>    pname = "hplip";
> -  version = "3.23.3";
> +  version = "3.23.8";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/hplip/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-5CYKmKKx2I0h6CVi3kGaohyVvJ4qzjWDNGqA/SF+B7Y=";
> +    sha256 = "sha256-98wF9ijAz9dQ5UrkFDHB390p6XaC8YtcW6XLLFtLG0Y=";

```suggestion
    hash = "sha256-98wF9ijAz9dQ5UrkFDHB390p6XaC8YtcW6XLLFtLG0Y=";
```
