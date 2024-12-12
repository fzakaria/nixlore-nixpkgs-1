From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: init at 3.1.8
Date: Thu, 12 Dec 2024 19:27:47 +0000
Message-ID: <326699.rc1882764085@nixpkgs.nixlore.dev>
In-Reply-To: <326699.patch.f8db37f3a1bb@nixpkgs.nixlore.dev>
References: <326699@nixpkgs.nixlore.dev> <326699.patch.f8db37f3a1bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326699#discussion_r1882764085
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -0,0 +1,221 @@
> [...]
> +      ];
> +    };
> +  };
> +
> +  meta = {
> +    description = "Cross-platform development library (Preview version)";
> +    homepage = "https://libsdl.org";
> +    license = lib.licenses.zlib;

```suggestion
    homepage = "https://libsdl.org";
    changelog = "https://github.com/libsdl-org/SDL/releases/tag/${src.tag}";
    license = lib.licenses.zlib;
```
