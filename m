From: "hbjydev" <hbjydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticktick: add arm package
Date: Fri, 21 Mar 2025 11:23:09 +0000
Message-ID: <391709.rc2007374662@nixpkgs.nixlore.dev>
In-Reply-To: <391709.patch.9cc14708b60a@nixpkgs.nixlore.dev>
References: <391709@nixpkgs.nixlore.dev> <391709.patch.9cc14708b60a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391709#discussion_r2007374662
X-GitHub-Login: hbjydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/ticktick/package.nix b/pkgs/by-name/ti/ticktick/package.nix
> @@ -14,14 +14,30 @@
> [...]
> +      hash = "sha256-e5N20FL2c6XdkDax0SMGigLuatXKZxb9c53sqQ5XVtM=";
> +    };
> +    aarch64-linux = fetchurl {
> +      url = "${baseUrl}/linux/linux_deb_arm64/ticktick-${_version}-arm64.deb";
> +      hash = "sha256-6/nzPL+TeEE31S0ngmsUFPZEfWtt4PVAEkMqSa8OpYI=";
> +    };
> +  };
> +in

```suggestion
let
  baseUrl = "https://d2atcrkye2ik4e.cloudfront.net/download";
in
```
This was all I meant
