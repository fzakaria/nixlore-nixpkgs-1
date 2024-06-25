From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: add a generic section on exploring package sets
Date: Tue, 25 Jun 2024 10:45:35 +0000
Message-ID: <317392.rc1652522562@nixpkgs.nixlore.dev>
In-Reply-To: <317392.patch.86446f38aee6@nixpkgs.nixlore.dev>
References: <317392@nixpkgs.nixlore.dev> <317392.patch.86446f38aee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317392#discussion_r1652522562
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/index.md b/doc/languages-frameworks/index.md
> @@ -2,6 +2,54 @@
> [...]
> +  javaPackages.mavenfod               javaPackages.openjfx19              javaPackages.override
> +  javaPackages.openjfx11              javaPackages.openjfx20              javaPackages.overrideDerivation
> +  ```
> +  :::
> +
> +- List all derivations on the command line with [`nix-env --query`](https://nixos.org/manual/nix/stable/command-ref/nix-env/query).
> +
> +  `nix-env` is the only convenient way to do that, as it will skip attributes that fail [assertions](https://nixos.org/manual/nix/stable/language/constructs#assertions), such as when a package is [marked as broken](#var-meta-broken).

```suggestion
  `nix-env` is the only convenient way to do that, as it will skip attributes that fail [assertions](https://nixos.org/manual/nix/stable/language/constructs#assertions), such as when a package is [marked as broken](#var-meta-broken), rather than failing the entire evaluation.
```
