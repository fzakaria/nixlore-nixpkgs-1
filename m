From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyrefly: init at 0.17.1
Date: Sun, 01 Jun 2025 09:32:51 +0000
Message-ID: <412863.rc2118941205@nixpkgs.nixlore.dev>
In-Reply-To: <412863.patch.b92f1fdc226d@nixpkgs.nixlore.dev>
References: <412863@nixpkgs.nixlore.dev> <412863.patch.b92f1fdc226d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412863#discussion_r2118941205
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  # requires unstable rust features
> +  RUSTC_BOOTSTRAP = 1;
> +
> +  nativeBuildInputs = [ rustPlatform.cargoSetupHook ];
> +
> +  meta = with lib; {
> +    description = "A fast type checker and IDE for Python";

Descriptions shouldn't start with an article (see pkgs/README.md)

```suggestion
    description = "Fast type checker and IDE for Python";
```
