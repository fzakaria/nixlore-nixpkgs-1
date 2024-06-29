From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Sat, 29 Jun 2024 19:57:19 +0000
Message-ID: <313013.rc1659969473@nixpkgs.nixlore.dev>
In-Reply-To: <313013.patch.12e1a9c466d0@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev> <313013.patch.12e1a9c466d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#discussion_r1659969473
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zelda64recomp/package.nix b/pkgs/by-name/ze/zelda64recomp/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +      repo = "DirectXShaderCompiler";
> +      rev = "v${version}";
> +      hash = "sha256-cKvY67WWrMd6ALqgVmeDyRIXy7s6RAP8gRvB6BNKmEo=";
> +      fetchSubmodules = true;
> +    };
> +  };
> +in
> +llvmPackages.stdenv.mkDerivation (finalAttrs: {

Why llvm clang is needed?
