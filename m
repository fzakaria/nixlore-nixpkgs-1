From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ts_query_ls: init at 1.0.1
Date: Sun, 01 Dec 2024 15:31:40 +0000
Message-ID: <350834.rc1864931019@nixpkgs.nixlore.dev>
In-Reply-To: <350834.patch.c9a3c08a8a51@nixpkgs.nixlore.dev>
References: <350834@nixpkgs.nixlore.dev> <350834.patch.c9a3c08a8a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350834#discussion_r1864931019
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/ts_query_ls/package.nix b/pkgs/by-name/ts/ts_query_ls/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +  doCheck = false; # no tests
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-CgX8lPOX3ZvoSD4SuKR8MTpKvLrhIbzrXqlKrvY0xzE=";
> +
> +  meta = {
> +    description = "An LSP implementation for Tree-sitter's query files";

```suggestion
    description = "LSP implementation for Tree-sitter's query files";
```

Indefinite articles at the beginning of the description were removed treewide a while ago.
