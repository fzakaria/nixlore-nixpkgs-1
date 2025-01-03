From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: init at v2025.1
Date: Fri, 03 Jan 2025 13:04:18 +0000
Message-ID: <370147.rc1901767501@nixpkgs.nixlore.dev>
In-Reply-To: <370147.patch.34478a3dbe85@nixpkgs.nixlore.dev>
References: <370147@nixpkgs.nixlore.dev> <370147.patch.34478a3dbe85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370147#discussion_r1901767501
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      targets for portable code deployment across diverse APIs and platforms.
> +    '';
> +    homepage = "https://shader-slang.com/";
> +    license = licenses.asl20-llvm;
> +    mainProgram = "slangc";
> +    platforms = platforms.all;
> +  };
> +}

```suggestion
})
```
