From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: init at v2025.1
Date: Fri, 03 Jan 2025 13:06:52 +0000
Message-ID: <370147.rc1901769451@nixpkgs.nixlore.dev>
In-Reply-To: <370147.patch.34478a3dbe85@nixpkgs.nixlore.dev>
References: <370147@nixpkgs.nixlore.dev> <370147.patch.34478a3dbe85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370147#discussion_r1901769451
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  name = "shader-slang";
> +  version = "v2024.17";
> +  nativeBuildInputs = [cmake python3];
> +  buildInputs = [llvmPackages_13.libllvm llvmPackages_13.clang-unwrapped xorg.libX11];
> +  src = fetchFromGitHub {
> +    owner = "shader-slang";
> +    repo = "slang";
> +    rev = version;

```suggestion
    rev = finalAttrs.version;
```
