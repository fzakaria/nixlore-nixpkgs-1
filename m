From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] upscaler: init at 1.4.0 (and dependencies)
Date: Mon, 11 Nov 2024 22:42:25 +0000
Message-ID: <327919.rc1837279362@nixpkgs.nixlore.dev>
In-Reply-To: <327919.patch.28ff185db16d@nixpkgs.nixlore.dev>
References: <327919@nixpkgs.nixlore.dev> <327919.patch.28ff185db16d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327919#discussion_r1837279362
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upscayl-ncnn/package.nix b/pkgs/by-name/up/upscayl-ncnn/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    # https://github.com/upscayl/upscayl-ncnn/pull/5
> +    ./fix_deprecated_glslang_include.patch
> +  ];
> +
> +  sourceRoot = "${finalAttrs.src.name}/src";
> +
> +  nativeBuildInputs = [
> +    cmake

```suggestion
    cmake
    glslang # for glslangvalidator
```
