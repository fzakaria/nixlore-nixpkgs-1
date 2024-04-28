From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] argc: support cross-compilation
Date: Sun, 28 Apr 2024 09:39:47 +0000
Message-ID: <305729.rc1582071780@nixpkgs.nixlore.dev>
In-Reply-To: <305729.patch.c0eb246672df@nixpkgs.nixlore.dev>
References: <305729@nixpkgs.nixlore.dev> <305729.patch.c0eb246672df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305729#discussion_r1582071780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +          + "-"
> +          + stdenv.buildPlatform.parsed.kernel.name;
> +      }).argc;
> +    };
> +  };
> +
> +  meta = with lib; {
> +    description = "A command-line options, arguments and sub-commands parser for bash";

```suggestion
    description = "Command-line options, arguments and sub-commands parser for bash";
```
