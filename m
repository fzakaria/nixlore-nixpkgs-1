From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add sphinx immaterial theme at version 0.11.11
Date: Sat, 03 Aug 2024 12:38:01 +0000
Message-ID: <319350.rc1702745390@nixpkgs.nixlore.dev>
In-Reply-To: <319350@nixpkgs.nixlore.dev>
References: <319350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319350#discussion_r1702745390
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-immaterial/default.nix b/pkgs/development/python-modules/sphinx-immaterial/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  env.npmDeps = fetchNpmDeps {
> +    name = "sphinx-immaterial-npm-deps";
> +    src = "${src}";
> +    hash = "sha256-NUKCAsn3Y9/gDkez5NgnCMKoQm45JSvR/oAepChDAJg=";
> +  };
> +
> +  meta = with lib; {
> +    description = "This theme is an adaptation of the popular mkdocs-material theme for the Sphinx documentation tool";

```suggestion
    description = "Adaptation of the popular mkdocs-material theme for the Sphinx documentation tool";
```
