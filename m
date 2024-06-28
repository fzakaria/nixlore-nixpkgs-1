From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.huepy: init at 1.2.1
Date: Fri, 28 Jun 2024 08:46:22 +0000
Message-ID: <322470.rc1658370129@nixpkgs.nixlore.dev>
In-Reply-To: <322470.patch.b3b3ed9a48b7@nixpkgs.nixlore.dev>
References: <322470@nixpkgs.nixlore.dev> <322470.patch.b3b3ed9a48b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322470#discussion_r1658370129
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/huepy/default.nix b/pkgs/development/python-modules/huepy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  buildInputs = [ pytest ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "huepy" ];
> +
> +  doCheck = false;

```suggestion
  # no test
  doCheck = false;
```
