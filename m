From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mdformat-wikilink: init at 0.2.0
Date: Wed, 19 Feb 2025 06:56:53 +0000
Message-ID: <331006.rc1961057848@nixpkgs.nixlore.dev>
In-Reply-To: <331006.patch.0034d8f39325@nixpkgs.nixlore.dev>
References: <331006@nixpkgs.nixlore.dev> <331006.patch.0034d8f39325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331006#discussion_r1961057848
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdformat-wikilink/default.nix b/pkgs/development/python-modules/mdformat-wikilink/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  dependencies = [
> +    markdown-it-py
> +    mdformat
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-cov

```suggestion
    pytest-cov-stub
```
