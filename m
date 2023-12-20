From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] louvre: init at 1.1.0-1
Date: Wed, 20 Dec 2023 00:07:20 +0000
Message-ID: <269247.rc1432051975@nixpkgs.nixlore.dev>
In-Reply-To: <269247.patch.a5bd05ad09b6@nixpkgs.nixlore.dev>
References: <269247@nixpkgs.nixlore.dev> <269247.patch.a5bd05ad09b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269247#discussion_r1432051975
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/louvre/package.nix b/pkgs/by-name/lo/louvre/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  preConfigure = ''
> +    cd src
> +  '';
> +
> +  meta = {
> +    description = "C++ library for building Wayland compositors";
> +    homepage = "https://github.com/CuarzoSoftware/Louvre";
> +    maintainers = [lib.maintainers.dblsaiko];

```suggestion
    maintainers = [ lib.maintainers.dblsaiko ];
```
