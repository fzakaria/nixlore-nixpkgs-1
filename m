From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mkdocs-autolinks-plugin: init at 0.7.1
Date: Thu, 21 Mar 2024 12:33:29 +0000
Message-ID: <297453.rc1533821270@nixpkgs.nixlore.dev>
In-Reply-To: <297453.patch.c0c089e8c615@nixpkgs.nixlore.dev>
References: <297453@nixpkgs.nixlore.dev> <297453.patch.c0c089e8c615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297453#discussion_r1533821270
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-autolinks-plugin/default.nix b/pkgs/development/python-modules/mkdocs-autolinks-plugin/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    owner = "zachhannum";
> +    repo = "mkdocs-autolinks-plugin";
> +    # The commit messages mention version 0.7.1, but the tag is v_071.
> +    rev = "e2b649eb4db23459bcec121838f27c92c81f9ce1";
> +    hash = "sha256-mEbuB9VwK7po1TqtJfBSkItOVlI3/W3nD2LYRHgPpTA=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
I recommend using `build-system` instead.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
