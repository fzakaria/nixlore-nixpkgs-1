From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Mon, 08 Apr 2024 12:09:21 +0000
Message-ID: <299429.rc1555712384@nixpkgs.nixlore.dev>
In-Reply-To: <299429.patch.4269d8e8e6d1@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev> <299429.patch.4269d8e8e6d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#discussion_r1555712384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-visualize/default.nix b/pkgs/tools/package-management/nix-visualize/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, pygraphviz
> +, setuptools
> +}:
> +
> +python.pkgs.buildPythonApplication rec {
> +  version = "1.0.5-unstable-2024-01-17";
> +  pname = "nix-visualize";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
