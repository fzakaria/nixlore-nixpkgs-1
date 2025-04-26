From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: add toolchains and llvm
Date: Sat, 26 Apr 2025 11:07:28 +0000
Message-ID: <398741.rc2061262069@nixpkgs.nixlore.dev>
In-Reply-To: <398741.patch.7005bac8be02@nixpkgs.nixlore.dev>
References: <398741@nixpkgs.nixlore.dev> <398741.patch.7005bac8be02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398741#discussion_r2061262069
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/toolchains/llvm.chapter.md b/doc/toolchains/llvm.chapter.md
> @@ -0,0 +1,35 @@
> [...]
> +  crossSystem = {
> +    useLLVM = true;
> +    linker = "lld";
> +  };
> +}
> +```
> +
> +Note that we set `linker` to `lld`. This is because LLVM has its own linker called "lld". By setting it, we utilize Clang and lld within this new instance of nixpkgs. There is a shorthand method which nixpkgs supports for building everything with LLVM: `pkgsLLVM`. This is easier to be used with `nix-build` (or `nix build`). This can be as simple as the following:

```suggestion
Note that we set `linker` to `lld`. This is because LLVM has its own linker called "lld". By setting it, we utilize Clang and lld within this new instance of nixpkgs. There is a shorthand method for building everything with LLVM: `pkgsLLVM`. This is easier to use with `nix-build` (or `nix build`):
```
