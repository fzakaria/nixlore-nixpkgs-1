From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kxstitch: init at unstable-2023-12-31
Date: Mon, 01 Jan 2024 17:02:19 +0000
Message-ID: <277909.rc1439059504@nixpkgs.nixlore.dev>
In-Reply-To: <277909.patch.8e780b4807a4@nixpkgs.nixlore.dev>
References: <277909@nixpkgs.nixlore.dev> <277909.patch.8e780b4807a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277909#discussion_r1439059504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kx/kxstitch/package.nix b/pkgs/by-name/kx/kxstitch/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    homepage = "https://invent.kde.org/graphics/kxstitch";
> +    description = "Cross stitch pattern and chart creation";
> +    maintainers = with lib.maintainers; [ eliandoran ];
> +    license = lib.licenses.gpl2Plus;
> +    platforms = lib.platforms.linux;
> +    mainProgram = "kxstitch";
> +  };
> +

```suggestion
  };
```
