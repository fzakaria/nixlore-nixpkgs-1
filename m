From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Thu, 12 Sep 2024 06:36:09 +0000
Message-ID: <314248.rc1756217461@nixpkgs.nixlore.dev>
In-Reply-To: <314248.rc1754958865@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev> <314248.rc1754958865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248#discussion_r1756217461
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix b/pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +
> +let
> +  version = "20240820";
> +  jawiki = fetchurl {
> +    url = "https://dumps.wikimedia.org/jawiki/${version}/jawiki-${version}-all-titles-in-ns0.gz";
> +    hash = "sha256-zL9EtZZFDHSzKyanirhMcI0Mcs2CBz2ox6VMWox9zHs=";
> +  };

Thanks!
I will switch it to your repo.

>  The filename is not versioned though, so you might want to make your own repo if you need that.

I don't think the version is very important.
