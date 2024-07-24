From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nlpo3: init at 1.3.0
Date: Wed, 24 Jul 2024 03:26:03 +0000
Message-ID: <318279.rc1689056229@nixpkgs.nixlore.dev>
In-Reply-To: <318279.patch.7a26f140f9ec@nixpkgs.nixlore.dev>
References: <318279@nixpkgs.nixlore.dev> <318279.patch.7a26f140f9ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318279#discussion_r1689056229
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nlpo3/default.nix b/pkgs/development/python-modules/nlpo3/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "nlpo3";
> +  version = "1.3.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.6" || pythonAtLeast "3.12";

```suggestion
  disabled = pythonAtLeast "3.12";
```

We don't have python older than 3.6 in-tree
