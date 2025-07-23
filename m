From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.langchain-experimental: Init at 0.3.4
Date: Wed, 23 Jul 2025 09:01:54 +0000
Message-ID: <421742.rc2224899163@nixpkgs.nixlore.dev>
In-Reply-To: <421742.patch.f622331fe8f1@nixpkgs.nixlore.dev>
References: <421742@nixpkgs.nixlore.dev> <421742.patch.f622331fe8f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421742#discussion_r2224899163
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-experimental/default.nix b/pkgs/development/python-modules/langchain-experimental/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "langchain-experimental";
> +  version = "0.3.4";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9";
> +

```suggestion
```

As this is an old version, you can get rid of it.
