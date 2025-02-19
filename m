From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mdformat-wikilink: init at 0.2.0
Date: Wed, 19 Feb 2025 07:00:53 +0000
Message-ID: <331006.rc1961062499@nixpkgs.nixlore.dev>
In-Reply-To: <331006.patch.0034d8f39325@nixpkgs.nixlore.dev>
References: <331006@nixpkgs.nixlore.dev> <331006.patch.0034d8f39325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331006#discussion_r1961062499
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdformat-wikilink/default.nix b/pkgs/development/python-modules/mdformat-wikilink/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "mdformat-wikilink";
> +  version = "0.2.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +

```suggestion
```
As 3.7 is already an old version, you can simply get rid of this.
