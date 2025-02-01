From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mkdocs-glightbox: init at 0.4.0
Date: Sat, 01 Feb 2025 23:18:10 +0000
Message-ID: <376757.rc1938363259@nixpkgs.nixlore.dev>
In-Reply-To: <376757.patch.11f3471ad45e@nixpkgs.nixlore.dev>
References: <376757@nixpkgs.nixlore.dev> <376757.patch.11f3471ad45e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376757#discussion_r1938363259
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-glightbox/default.nix b/pkgs/development/python-modules/mkdocs-glightbox/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pythonImportsCheck = [
> +    "mkdocs_glightbox"
> +  ];
> +
> +  meta = {
> +    description = "MkDocs plugin supports image lightbox (zoom effect) with GLightbox";
> +    homepage = "https://github.com/blueswen/mkdocs-glightbox";
> +    changelog = "https://github.com/blueswen/mkdocs-glightbox/blob/${src.rev}/CHANGELOG";

```suggestion
    changelog = "https://github.com/blueswen/mkdocs-glightbox/blob/v${version}/CHANGELOG";
```
Better not to rely on `src` attributes here.
