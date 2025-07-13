From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: remove propagated-build-inputs when static
Date: Sun, 13 Jul 2025 13:26:20 +0000
Message-ID: <411293.rc2203391367@nixpkgs.nixlore.dev>
In-Reply-To: <411293.patch.a36d61d09903@nixpkgs.nixlore.dev>
References: <411293@nixpkgs.nixlore.dev> <411293.patch.a36d61d09903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411293#discussion_r2203391367
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/modular/packaging/components.nix b/pkgs/tools/package-management/nix/modular/packaging/components.nix
> @@ -327,6 +340,7 @@ in
>      setVersionLayer
>      mesonBuildLayer
>      mesonLibraryLayer
> +    fixupStaticLayer

```suggestion
```
