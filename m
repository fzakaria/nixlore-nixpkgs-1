From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] affine: init at 0.13.1
Date: Sun, 24 Mar 2024 14:39:57 +0000
Message-ID: <294925.rc1536831987@nixpkgs.nixlore.dev>
In-Reply-To: <294925.patch.c239be04a830@nixpkgs.nixlore.dev>
References: <294925@nixpkgs.nixlore.dev> <294925.patch.c239be04a830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294925#discussion_r1536831987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  };
> +  nativeBuildInputs = [
> +    copyDesktopItems
> +  ];
> +  sourceRoot = ".";
> +  unpackPhase = ''
> +    mkdir $out
> +    ${unzip}/bin/unzip $src -d $out

```suggestion
    unzip $src -d $out
```
unzip should go to nativeBuildInputs
