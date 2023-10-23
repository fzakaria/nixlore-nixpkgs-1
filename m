From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyprland: init at 1.4.1
Date: Mon, 23 Oct 2023 22:43:17 +0000
Message-ID: <263010.rc1369333815@nixpkgs.nixlore.dev>
In-Reply-To: <263010.patch.6530f35f4e74@nixpkgs.nixlore.dev>
References: <263010@nixpkgs.nixlore.dev> <263010.patch.6530f35f4e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263010#discussion_r1369333815
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyprland/package.nix b/pkgs/by-name/py/pyprland/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "pyprland";
> +    rev = "02de5fbc7643b52369775060e697c75730448dd7";
> +    sha256 = "14gxwxsj261gfyqs938x2gz3bsswrh1j2gchfsb6bdw3cx7ixz0r";
> +  });
> +
> +  nativeBuildInputs = with python311.pkgs; [
> +    poetry-core
> +  ];

```suggestion
  nativeBuildInputs = with python311.pkgs; [ poetry-core ];
```
