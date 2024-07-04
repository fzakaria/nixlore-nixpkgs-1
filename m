From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: build from source
Date: Thu, 04 Jul 2024 12:33:57 +0000
Message-ID: <324541.rc1665648203@nixpkgs.nixlore.dev>
In-Reply-To: <324541.patch.13f7c7ef76b5@nixpkgs.nixlore.dev>
References: <324541@nixpkgs.nixlore.dev> <324541.patch.13f7c7ef76b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324541#discussion_r1665648203
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -1,19 +1,229 @@
> [...]
> +  unset_dns = fetchurl {
> +    url = "https://github.com/clash-verge-rev/set-dns-script/releases/download/script/unset_dns.sh";
> +    hash = "sha256-Nj0bYqUvtxxMVi1Kv5OydWrmO+fhJyMUkSeO8AnjWmo=";
> +  };
> +  country = fetchurl {
> +    url = "https://github.com/MetaCubeX/meta-rules-dat/releases/download/latest/country.mmdb";
> +    hash = "sha256-eb5jeWzpP/nblMBGTMDsXSYh/rD5jxk/RWpDNFtyhTs=";
> +  };

Do they contain stable hashes?
