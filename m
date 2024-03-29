From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetryPlugins.poetry-plugin-poeblix: init at 0.10.0
Date: Fri, 29 Mar 2024 15:33:13 +0000
Message-ID: <295651.rc1544627169@nixpkgs.nixlore.dev>
In-Reply-To: <295651.patch.6a3ecb0f6a13@nixpkgs.nixlore.dev>
References: <295651@nixpkgs.nixlore.dev> <295651.patch.6a3ecb0f6a13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295651#discussion_r1544627169
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/plugins/poetry-plugin-poeblix.nix b/pkgs/tools/package-management/poetry/plugins/poetry-plugin-poeblix.nix
> @@ -0,0 +1,37 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, poetry-core
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "poetry-plugin-poeblix";

```suggestion
  pname = "poeblix";
```
That's what it's called on PyPI.
