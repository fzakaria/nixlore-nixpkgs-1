From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] contour: 0.4.3.6442 -> 0.5.1.7247
Date: Wed, 13 Nov 2024 16:47:15 +0000
Message-ID: <353255.rc1840799752@nixpkgs.nixlore.dev>
In-Reply-To: <353255.patch.b1fa370d51ae@nixpkgs.nixlore.dev>
References: <353255@nixpkgs.nixlore.dev> <353255.patch.b1fa370d51ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353255#discussion_r1840799752
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10302,11 +10299,20 @@ with pkgs;
> [...]
>    };
>  
> +  libusbgx = callPackage ../development/libraries/libusbgx { };
> +
> +  libusbsio = callPackage ../development/libraries/libusbsio { };
> +
> +  libucontext = callPackage ../development/libraries/libucontext { };
> +

```suggestion
```
