From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: init at v2025.1
Date: Fri, 03 Jan 2025 12:56:22 +0000
Message-ID: <370147.rc1901760872@nixpkgs.nixlore.dev>
In-Reply-To: <370147.patch.34478a3dbe85@nixpkgs.nixlore.dev>
References: <370147@nixpkgs.nixlore.dev> <370147.patch.34478a3dbe85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370147#discussion_r1901760872
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      HLSL and GLSL shaders. The Slang compiler also supports multiple backend
> +      targets for portable code deployment across diverse APIs and platforms.
> +    '';
> +    homepage = "https://shader-slang.com/";
> +    license = licenses.asl20-llvm;
> +    mainProgram = "slangc";
> +    platforms = platforms.all;
> +  };

You should add yourself as maintainer in `meta.maintainers`
