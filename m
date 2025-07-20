From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pkgs/top-level/stage.nix: add crossStdenv
Date: Sun, 20 Jul 2025 11:19:01 +0000
Message-ID: <410056.rc2217768940@nixpkgs.nixlore.dev>
In-Reply-To: <410056.patch.0be7afc703a7@nixpkgs.nixlore.dev>
References: <410056@nixpkgs.nixlore.dev> <410056.patch.0be7afc703a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410056#discussion_r2217768940
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -9,6 +9,9 @@
>    and newer series. However, embedded chips without LSX (Loongson SIMD eXtension), such as 2K0300 SoC, are not
>    supported. `pkgsCross.loongarch64-linux-embedded` can be used to build software and systems for these platforms.
>  
> +- A new cross compilation mechanism called `crossStdenv` has been added. It is recommended to use `crossStdenv` as
> +  variants such as `pkgsCross`, `pkgsLLVM`, and `pkgsStatic` usage will no longer be permitted to be used in nixpkgs.

Although not used everywhere, yet, and unfortunately very hard to enforce via CI, we have a "one sentence per line" rule for docs:

https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line

Thus:

```suggestion
- A new cross compilation mechanism called `crossStdenv` has been added.
  It is recommended to use `crossStdenv` as variants such as `pkgsCross`, `pkgsLLVM`, and `pkgsStatic` usage will no longer be permitted to be used in nixpkgs.
```
