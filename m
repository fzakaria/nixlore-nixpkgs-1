From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.minttea: init at 0.0.1
Date: Thu, 21 Dec 2023 21:11:17 +0000
Message-ID: <275721.rc1434516987@nixpkgs.nixlore.dev>
In-Reply-To: <275721.patch.c3bda6dc3042@nixpkgs.nixlore.dev>
References: <275721@nixpkgs.nixlore.dev> <275721.patch.c3bda6dc3042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275721#discussion_r1434516987
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/minttea/default.nix b/pkgs/development/ocaml-modules/minttea/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/leostera/minttea/releases/download/${version}/minttea-${version}.tbz";
> +    hash = "sha256-+4nVeYKx2A2i2nll/PbStcEa+Dvxd0T7e/KsdJqY4bI=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    mdx

```suggestion
```

The `mdx` library should not be propagated.

Are you sure it is even needed at build time?
