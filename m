From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mbzero: init at 0.4
Date: Thu, 12 Jun 2025 00:50:33 +0000
Message-ID: <365120.rc2141320355@nixpkgs.nixlore.dev>
In-Reply-To: <365120.patch.59dc7d5d8e0d@nixpkgs.nixlore.dev>
References: <365120@nixpkgs.nixlore.dev> <365120.patch.59dc7d5d8e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365120#discussion_r2141320355
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mbzero/default.nix b/pkgs/development/python-modules/mbzero/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  dependencies = [
> +    requests
> +    requests-oauthlib
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pythonImportsCheckHook

Soryr i was maybe unclear on how to use it, it's a regular attribute in the package declaration:

```nix
pythonCheckImports = [ "mbzero" ];
```
