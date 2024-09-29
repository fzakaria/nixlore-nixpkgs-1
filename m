From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add sphinx immaterial theme at version 12.2
Date: Sun, 29 Sep 2024 11:34:21 +0000
Message-ID: <332047.rc1780021927@nixpkgs.nixlore.dev>
In-Reply-To: <332047.patch.25b13527ffdb@nixpkgs.nixlore.dev>
References: <332047@nixpkgs.nixlore.dev> <332047.patch.25b13527ffdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332047#discussion_r1780021927
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-immaterial/default.nix b/pkgs/development/python-modules/sphinx-immaterial/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +      This theme is a fork of the sphinx-material theme, which proved the concept of a Sphinx theme based
> +      on an earlier version of the mkdocs-material theme, but has now significantly diverged from the
> +      upstream mkdocs-material repository.
> +    '';
> +    lib.homepage = "https://jbms.github.io/sphinx-immaterial/";
> +    lib.license = lib.licenses.mit;
> +    lib.maintainers = with lib.maintainers; [ jsqu4re ];

```suggestion
    description = "Adaptation of the popular mkdocs-material theme for the Sphinx documentation tool";
    longDescription = ''
      This theme is regularly maintained to stay up to date with the upstream mkdocs-material repository.
      The HTML templates, JavaScript, and styles from the mkdocs-material theme are incorporated directly
      with mostly minor modifications.

      Independent of the upstream mkdocs-material theme, this theme integrates with and significantly
      extends Sphinx’s API documentation functionality.

      This theme is a fork of the sphinx-material theme, which proved the concept of a Sphinx theme based
      on an earlier version of the mkdocs-material theme, but has now significantly diverged from the
      upstream mkdocs-material repository.
    '';
    homepage = "https://jbms.github.io/sphinx-immaterial/";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ jsqu4re ];
```
