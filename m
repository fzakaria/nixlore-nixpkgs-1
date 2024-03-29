From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dlang dstep: init at 1.0.4
Date: Fri, 29 Mar 2024 17:41:56 +0000
Message-ID: <299797.rc1544725874@nixpkgs.nixlore.dev>
In-Reply-To: <299797.patch.4f6dbf269650@nixpkgs.nixlore.dev>
References: <299797@nixpkgs.nixlore.dev> <299797.patch.4f6dbf269650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299797#discussion_r1544725874
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dstep/package.nix b/pkgs/by-name/ds/dstep/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    x86_64-darwin = fetchzip {
> +      url = "https://github.com/jacob-carlborg/dstep/releases/download/v${version}/dstep-${version}-macos.tar.xz";
> +      hash = "sha256-ZYFmIKYgbejU23z+0agagzNJqfS0Q3P9oe9OA75GUQk=";
> +    };
> +  };
> +in stdenv.mkDerivation {
> +  pname = "dstep";
> +  version = "1.0.0";

```suggestion
  inherit version;
```
