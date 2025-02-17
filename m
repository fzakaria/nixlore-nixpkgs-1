From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Mon, 17 Feb 2025 13:37:18 +0000
Message-ID: <371541.rc1958256535@nixpkgs.nixlore.dev>
In-Reply-To: <371541@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1958256535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beancount/3.nix b/pkgs/development/python-modules/beancount/3.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +buildPythonPackage rec {
> +  version = "3.0.0";
> +  pname = "beancount";
> +  pyproject = true;
> +
> +  disabled = !isPy3k;
> +

```suggestion
```
we don't support python 2 at all anymore
