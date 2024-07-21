From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brother-dcpl2550dw: init at 4.0.0-1
Date: Sun, 21 Jul 2024 19:35:59 +0000
Message-ID: <321125.rc1685800171@nixpkgs.nixlore.dev>
In-Reply-To: <321125.patch.0d09968cd69f@nixpkgs.nixlore.dev>
References: <321125@nixpkgs.nixlore.dev> <321125.patch.0d09968cd69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321125#discussion_r1685800171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brother-dcpl2550dw/package.nix b/pkgs/by-name/br/brother-dcpl2550dw/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://download.brother.com/welcome/dlf103577/dcpl2550dwpdrv-${version}.i386.deb";
> +    sha256 = "01mrshcnr911bvd82xrb1sr6xybpsybzcdpjqs6896g56llbqrc0";
> +  };
> +
> +  # unpackCmd = "dpkg-deb -x $src .";
> +

```suggestion
```
