From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python312Packages.mkdocs-simple-blog: init at 0.2.0
Date: Sun, 06 Apr 2025 20:43:37 +0000
Message-ID: <396255.rc2030265718@nixpkgs.nixlore.dev>
In-Reply-To: <396255.patch.f1fc556927e7@nixpkgs.nixlore.dev>
References: <396255@nixpkgs.nixlore.dev> <396255.patch.f1fc556927e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396255#discussion_r2030265718
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  # but still check that the module can be imported
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "mkdocs_simple_blog" ];
> +
> +  meta = {
> +    description = "A simple blog generator plugin for MkDocs";
> +    homepage = "https://github.com/FernandoCelmer/mkdocs-simple-blog";

```suggestion
    homepage = "https://github.com/FernandoCelmer/mkdocs-simple-blog";
    changelog = "https://github.com/FernandoCelmer/mkdocs-simple-blog/releases/tag/v${version}";
```
