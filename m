From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Tue, 19 Dec 2023 01:16:35 +0000
Message-ID: <270537.rc1430801561@nixpkgs.nixlore.dev>
In-Reply-To: <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1430801561
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -154,4 +165,147 @@ in
> [...]
> +  packagesFromDirectoryRecursive =
> +    # Options.
> +    {
> +      /*
> +        `pkgs.callPackage`
> +
> +        Type:
> +          (Path | AttrSet -> a) -> AttrSet -> a

```suggestion
          (Path -> a) -> AttrSet -> a
```

Will always be called with a `Path`
