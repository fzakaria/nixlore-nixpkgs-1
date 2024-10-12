From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.examples: init at 1.0.2
Date: Sat, 12 Oct 2024 07:32:20 +0000
Message-ID: <299322.rc1797625433@nixpkgs.nixlore.dev>
In-Reply-To: <299322.patch.8e2193c6964a@nixpkgs.nixlore.dev>
References: <299322@nixpkgs.nixlore.dev> <299322.patch.8e2193c6964a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299322#discussion_r1797625433
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/examples/default.nix b/pkgs/development/python-modules/examples/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, fetchFromGitHub
> +, poetry-core
> +, pydantic_1
> +, pytestCheckHook
> +}:
> +buildPythonPackage rec {
> +  pname = "examples";
> +  version = "1.0.2";

```suggestion
  version = "0-unstable-2021-05-26";
```
