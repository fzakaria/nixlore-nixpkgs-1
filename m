From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freerdp: drop freerdp 2.x, move to by-name
Date: Tue, 25 Mar 2025 07:26:05 +0000
Message-ID: <392754.rc2011476280@nixpkgs.nixlore.dev>
In-Reply-To: <392754.patch.947167d380cc@nixpkgs.nixlore.dev>
References: <392754@nixpkgs.nixlore.dev> <392754.patch.947167d380cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392754#discussion_r2011476280
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13384,19 +13384,7 @@ with pkgs;
> [...]
> -      freerdp3 = callPackage ../applications/networking/remote/freerdp/3.nix {};
> -    })
> -    freerdp
> -    freerdp3
> -    ;
> -
> -  freerdpUnstable = freerdp;
> +  freerdp3 = freerdp;

this should also go to `aliases.nix`
