From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python312Packages.mkdocs-simple-blog: init at 0.2.0
Date: Sun, 06 Apr 2025 20:42:59 +0000
Message-ID: <396255.rc2030265503@nixpkgs.nixlore.dev>
In-Reply-To: <396255.patch.f1fc556927e7@nixpkgs.nixlore.dev>
References: <396255@nixpkgs.nixlore.dev> <396255.patch.f1fc556927e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396255#discussion_r2030265503
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  # Since there are no tests in the repository, we can disable the test phase
> +  # but still check that the module can be imported
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "mkdocs_simple_blog" ];
> +
> +  meta = {
> +    description = "A simple blog generator plugin for MkDocs";

```suggestion
    description = "Simple blog generator plugin for MkDocs";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
