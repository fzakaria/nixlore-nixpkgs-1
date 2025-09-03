From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean-lsp-mcp: init at 0.6.0
Date: Wed, 03 Sep 2025 07:03:24 +0000
Message-ID: <424646.rc2317970768@nixpkgs.nixlore.dev>
In-Reply-To: <424646.patch.e06177b0440c@nixpkgs.nixlore.dev>
References: <424646@nixpkgs.nixlore.dev> <424646.patch.e06177b0440c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424646#discussion_r2317970768
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean-lsp-mcp/package.nix b/pkgs/by-name/le/lean-lsp-mcp/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  dependencies = with python3Packages; [
> +    leanclient
> +    mcp
> +  ];
> +
> +  pythonImportsCheck = false; # Ran into a build error: module `1` not found.
> +  dontCheckRuntimeDeps = true;
> +  doCheck = true;

```suggestion
  doCheck = true; # no test
```
