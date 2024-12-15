From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.compiledb: move to pkgs/by-name
Date: Sun, 15 Dec 2024 17:10:39 +0000
Message-ID: <365250.rc1885770496@nixpkgs.nixlore.dev>
In-Reply-To: <365250.patch.100a5e4fe826@nixpkgs.nixlore.dev>
References: <365250@nixpkgs.nixlore.dev> <365250.patch.100a5e4fe826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365250#discussion_r1885770496
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compiledb/package.nix b/pkgs/by-name/co/compiledb/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  coreutils,
> +  python3Packages,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "compiledb";
> +  version = "0.10.1";
> +

```suggestion
  pyproject = true;
```
