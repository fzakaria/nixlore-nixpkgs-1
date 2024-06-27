From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnome2.gnome_vfs: remove
Date: Thu, 27 Jun 2024 11:36:47 +0000
Message-ID: <322862.rc1656976178@nixpkgs.nixlore.dev>
In-Reply-To: <322862@nixpkgs.nixlore.dev>
References: <322862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322862#discussion_r1656976178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/verbiste/default.nix b/pkgs/applications/misc/verbiste/default.nix
> @@ -1,18 +1,18 @@
> [...]
>  
> -  version = "0.1.47";
> +  version = "0.1.48";
>  
>    src = fetchurl {
>      url = "https://perso.b2b2c.ca/~sarrazip/dev/${pname}-${version}.tar.gz";
> -    sha256 = "02kzin3pky2q2jnihrch8y0hy043kqqmzxq8j741x80kl0j1qxkm";
> +    sha256 = "qp0OFpH4DInWjzraDI6+CeKh85JkbwVYHlJruIrGnBM=";

```suggestion
    hash = "sha256-qp0OFpH4DInWjzraDI6+CeKh85JkbwVYHlJruIrGnBM=";
```
