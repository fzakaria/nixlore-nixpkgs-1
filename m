From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] `devShellTools`: add environment functions
Date: Thu, 18 Jul 2024 23:27:47 +0000
Message-ID: <324789.rc1683600876@nixpkgs.nixlore.dev>
In-Reply-To: <324789.patch.b5389e2ae9ce@nixpkgs.nixlore.dev>
References: <324789@nixpkgs.nixlore.dev> <324789.patch.b5389e2ae9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324789#discussion_r1683600876
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dev-shell-tools/tests/default.nix b/pkgs/build-support/dev-shell-tools/tests/default.nix
> @@ -42,4 +64,112 @@ in
> [...]
> +        foo = "foo";
> +        list = [ 1 2 3 ];
> +        pathDefaultNix = ./default.nix;
> +        stringWithDep = "Exe: ${hello}/bin/hello";
> +        aPackageAttrSet = hello;
> +        anOutPath = hello.outPath;
> +        anAnAlternateOutput = zlib.dev;
> +        args = [ "args must not added to the environment" "Nix doesn't do it." ];

```suggestion
        args = [ "args must not be added to the environment" "Nix doesn't do it." ];
```
