From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ztools: init at 7/3.1
Date: Mon, 17 Mar 2025 18:37:25 +0000
Message-ID: <390419.rc1999400207@nixpkgs.nixlore.dev>
In-Reply-To: <390419.patch.2a3b95357c0f@nixpkgs.nixlore.dev>
References: <390419@nixpkgs.nixlore.dev> <390419.patch.2a3b95357c0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390419#discussion_r1999400207
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zt/ztools/package.nix b/pkgs/by-name/zt/ztools/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    groff
> +    unixtools.col
> +  ];
> +
> +  # compiler flags as defaults have changed
> +  NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -Wno-implicit-int";

```suggestion
  # compiler flags as defaults have changed
  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -Wno-implicit-int";
```
