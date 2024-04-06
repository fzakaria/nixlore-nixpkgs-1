From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add loco-cli
Date: Sat, 06 Apr 2024 15:13:15 +0000
Message-ID: <301911.rc1554626688@nixpkgs.nixlore.dev>
In-Reply-To: <301911.patch.52d326729054@nixpkgs.nixlore.dev>
References: <301911@nixpkgs.nixlore.dev> <301911.patch.52d326729054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301911#discussion_r1554626688
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loco-cli/package.nix b/pkgs/by-name/lo/loco-cli/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "loco-rs";
> +    repo = "loco";
> +    rev = "51e0362";
> +    hash = "sha256-ZiAl+Ru2ggLy7RRqQySwKRbWtGesR7ZgREIpHKrJ00Q=";
> +    sparseCheckout = [ "loco-cli" ];
> +  };
> +
> +  cargoLock = { lockFile = ./Cargo.lock; };

```suggestion
  cargoLock.lockFile = ./Cargo.lock;
```
