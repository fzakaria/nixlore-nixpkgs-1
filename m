From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: 3.23.3 -> 3.23.8
Date: Wed, 22 Nov 2023 00:46:58 +0000
Message-ID: <269006.rc1401375679@nixpkgs.nixlore.dev>
In-Reply-To: <269006.patch.eff5176f704d@nixpkgs.nixlore.dev>
References: <269006@nixpkgs.nixlore.dev> <269006.patch.eff5176f704d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269006#discussion_r1401375679
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
> @@ -14,16 +14,16 @@
> [...]
> -    sha256 = "sha256-5CYKmKKx2I0h6CVi3kGaohyVvJ4qzjWDNGqA/SF+B7Y=";
> +    sha256 = "sha256-98wF9ijAz9dQ5UrkFDHB390p6XaC8YtcW6XLLFtLG0Y=";
>    };
>  
>    plugin = fetchurl {
>      url = "https://developers.hp.com/sites/default/files/${pname}-${version}-plugin.run";
> -    sha256 = "sha256-AyZBiF1B42dGnJeoJLFSCGNK83c86ZAM2uFciuv2H4A=";
> +    sha256 = "sha256-frsgye3f0M3HE2trKRlfFvMnDEwe+z74IumCdVPrcSY=";

```suggestion
    hash = "sha256-frsgye3f0M3HE2trKRlfFvMnDEwe+z74IumCdVPrcSY=";
```
