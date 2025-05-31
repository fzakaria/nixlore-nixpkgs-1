From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Sat, 31 May 2025 21:10:29 +0000
Message-ID: <412746.rc2118257431@nixpkgs.nixlore.dev>
In-Reply-To: <412746.patch.0a7e3cfa0e75@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.patch.0a7e3cfa0e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2118257431
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -164,9 +164,54 @@ in
> [...]
> +
> +      writeScript "say-hello-${name}" ''
> +        export PATH=${lib.strings.makeBinPath [hello]}
> +        hello -g "Hello ${name}!"
> +      ''
> +      ```
> +
> +    In another file, call `say-hello.nix` it without worrying about passing all

```suggestion
    In another file, call `say-hello.nix` without worrying about passing all
```
