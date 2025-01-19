From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.typer: 0.12.5 -> 0.15.1
Date: Sun, 19 Jan 2025 04:16:54 +0000
Message-ID: <374010.rc1921413933@nixpkgs.nixlore.dev>
In-Reply-To: <374010.patch.dfddec2a3c62@nixpkgs.nixlore.dev>
References: <374010@nixpkgs.nixlore.dev> <374010.patch.dfddec2a3c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374010#discussion_r1921413933
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
> @@ -18,14 +18,14 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-9ZLwib7cyOwbl0El1khRApw7GvFF8ErKZNaUEPDJtyI=";
> +    hash = "sha256-oFiMCn+mihl4oGmBhld3j4ar5v9epqv0cvlAoIv+Two=";
>    };
>  
>    nativeBuildInputs = [ pdm-backend ];

```suggestion
  build-system = [ pdm-backend ];
```

and dependencies, please.
