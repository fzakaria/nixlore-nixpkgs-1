From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazylibrarian: init at 0-unstable-2025-07-08
Date: Thu, 31 Jul 2025 03:04:03 +0000
Message-ID: <423722.rc2244244712@nixpkgs.nixlore.dev>
In-Reply-To: <423722.patch.45e594186aae@nixpkgs.nixlore.dev>
References: <423722@nixpkgs.nixlore.dev> <423722.patch.45e594186aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423722#discussion_r2244244712
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazylibrarian/package.nix b/pkgs/by-name/la/lazylibrarian/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    pythonImportsCheck = [
> +      "slskd_api"
> +    ];
> +  };
> +in
> +python3Packages.buildPythonApplication rec {
> +  pname = "lazylibrarian";
> +  version = "0-unstable-2025-07-08";

[pyproject.toml](https://gitlab.com/LazyLibrarian/LazyLibrarian/-/blob/master/pyproject.toml?ref_type=heads#L10)

```suggestion
  version = "2025.01.09-unstable-2025-07-08";
```
