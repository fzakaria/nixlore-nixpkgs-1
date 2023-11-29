From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] 23.11 release notes: editing updates
Date: Wed, 29 Nov 2023 16:28:07 +0000
Message-ID: <270967.rc1409557162@nixpkgs.nixlore.dev>
In-Reply-To: <270967.patch.0fc9c809bfa6@nixpkgs.nixlore.dev>
References: <270967@nixpkgs.nixlore.dev> <270967.patch.0fc9c809bfa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270967#discussion_r1409557162
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -267,172 +263,448 @@
> [...]
> +  JVM 21). Also some products like `llvm-installable-svm` and
> +  `native-image-svm` were incorporate to the main GraalVM derivation, so
> +  they're included by default.
>  
> -- GraalPy (`graalCEPackages.graalpy`), TruffleRuby (`graalCEPackages.truffleruby`), GraalJS (`graalCEPackages.graaljs`) and GraalNodeJS (`grallCEPackages.graalnodejs`) are now indepedent from the main GraalVM derivation.
> +- GraalPy (`graalCEPackages.graalpy`), TruffleRuby
> +  (`graalCEPackages.truffleruby`), GraalJS (`graalCEPackages.graaljs`) and
> +  GraalNodeJS (`grallCEPackages.graalnodejs`) are now indepedent from the main

```suggestion
  GraalNodeJS (`grallCEPackages.graalnodejs`) are now independent from the main
```
