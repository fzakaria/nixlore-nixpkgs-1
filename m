From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpustat: init at 0.1.5
Date: Thu, 29 Feb 2024 22:46:10 +0000
Message-ID: <292338.rc1508279757@nixpkgs.nixlore.dev>
In-Reply-To: <292338.patch.db0bcdd637d7@nixpkgs.nixlore.dev>
References: <292338@nixpkgs.nixlore.dev> <292338.patch.db0bcdd637d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292338#discussion_r1508279757
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpustat/package.nix b/pkgs/by-name/gp/gpustat/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  buildInputs = [
> +    fontconfig
> +    libGL
> +    libxkbcommon
> +    xorg.libX11
> +    xorg.libXcursor
> +    xorg.libXi
> +    xorg.libXrandr

```suggestion
    libX11
    libXcursor
    libXi
    libXrandr
```
