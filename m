From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] drbd: 9.19.1 -> 9.27.0 (utils), 9.2.7 kernel driver added
Date: Tue, 30 Jan 2024 09:40:59 +0000
Message-ID: <278984.rc1470875334@nixpkgs.nixlore.dev>
In-Reply-To: <278984.patch.d586d4dcef6f@nixpkgs.nixlore.dev>
References: <278984@nixpkgs.nixlore.dev> <278984.patch.d586d4dcef6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278984#discussion_r1470875334
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/drbd/driver.nix b/pkgs/os-specific/linux/drbd/driver.nix
> @@ -0,0 +1,58 @@
> [...]
> +  name = "drbd-${version}-${kernel.version}";
> +  version = "9.2.7";
> +  sha256 = "1355ns10z0fjgqsdpf09qfy01j8lg2n7zy4kclmar3s798n3mh56";
> +
> +  src = fetchurl {
> +    url = "https://pkg.linbit.com//downloads/drbd/9/drbd-${version}.tar.gz";
> +    inherit sha256;
> +  };

```suggestion

  src = fetchurl {
    url = "https://pkg.linbit.com//downloads/drbd/9/drbd-${version}.tar.gz";
    sha256 = "1355ns10z0fjgqsdpf09qfy01j8lg2n7zy4kclmar3s798n3mh56";
  };
```
