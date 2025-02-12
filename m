From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waywall: init at 0-unstable-2025-02-07
Date: Wed, 12 Feb 2025 18:16:14 +0000
Message-ID: <380318.rc1953181887@nixpkgs.nixlore.dev>
In-Reply-To: <380318.patch.6d3b92dbaca2@nixpkgs.nixlore.dev>
References: <380318@nixpkgs.nixlore.dev> <380318.patch.6d3b92dbaca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380318#discussion_r1953181887
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waywall/package.nix b/pkgs/by-name/wa/waywall/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    meson
> +    ninja
> +    pkg-config
> +    wayland-scanner

```suggestion
    wayland-protocols
    wayland-scanner
```
Upstream uses [`wayland-protocols`](https://github.com/tesselslate/waywall/blob/be96e20997c5886af9661d9832b7902aba1e5311/meson.build#L34C33-L34C50)
