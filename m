From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-playground: init at 1.0.1
Date: Mon, 24 Feb 2025 08:45:59 +0000
Message-ID: <384171.rc1967215522@nixpkgs.nixlore.dev>
In-Reply-To: <384171.r2636312711@nixpkgs.nixlore.dev>
References: <384171@nixpkgs.nixlore.dev> <384171.r2636312711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384171#discussion_r1967215522
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nix-playground/default.nix b/pkgs/development/python-modules/nix-playground/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  rich,
> +
> +  # tests
> +  cacert,
> +  pytest,
> +}:
> +
> +buildPythonPackage rec {

```suggestion
python3Packages.buildPythonApplication rec {
```
