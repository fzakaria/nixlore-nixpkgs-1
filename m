From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rwpspread: init at 0.1.8
Date: Sat, 27 Jan 2024 01:12:14 +0000
Message-ID: <284144.rc1468269128@nixpkgs.nixlore.dev>
In-Reply-To: <284144.patch.2fbef4e3faf8@nixpkgs.nixlore.dev>
References: <284144@nixpkgs.nixlore.dev> <284144.patch.2fbef4e3faf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284144#discussion_r1468269128
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rw/rwpspread/package.nix b/pkgs/by-name/rw/rwpspread/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    owner = "0xk1f0";
> +    repo = "rwpspread";
> +    rev = "v${version}";
> +    hash = "sha256-slxsicASZ7JoUnnQf4R3xFB4zgtt4ZOZCU0NcbgBneM=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

```suggestion
    lockFile = "${src}/Cargo.lock";
```
prevents needing to vendor some massive lockfile
