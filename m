From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symcc: init at 1.0-unstable-2024-07-16
Date: Fri, 08 Nov 2024 18:05:42 +0000
Message-ID: <351654.rc1834857934@nixpkgs.nixlore.dev>
In-Reply-To: <351654.patch.92dd7dbb617b@nixpkgs.nixlore.dev>
References: <351654@nixpkgs.nixlore.dev> <351654.patch.92dd7dbb617b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351654#discussion_r1834857934
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/symcc/package.nix b/pkgs/by-name/sy/symcc/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    ninja
> +    llvm_17
> +    clang_17
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    z3

```suggestion
    llvm_17
    z3
```
Otherwise the build fails if you set strictDeps = true.
