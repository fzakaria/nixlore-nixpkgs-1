From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.omemo: init at 1.2.0, python3Packages.twomemo: init at 1.1.0, python3Packages.oldmemo: init at 1.1.0
Date: Tue, 20 May 2025 15:41:08 +0000
Message-ID: <407423.rc2098303949@nixpkgs.nixlore.dev>
In-Reply-To: <407423.patch.5ad9000aba60@nixpkgs.nixlore.dev>
References: <407423@nixpkgs.nixlore.dev> <407423.patch.5ad9000aba60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407423#discussion_r2098303949
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omemo/default.nix b/pkgs/development/python-modules/omemo/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    pytestCheckHook
> +    oldmemo
> +  ];
> +
> +  pythonImportsCheck = [
> +    "omemo"
> +  ];
> +

This needs to be set as well:

```suggestion
  doCheck = false;
  
```
