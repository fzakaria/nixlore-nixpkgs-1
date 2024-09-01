From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pythonqwt: init at 0.12.7
Date: Sun, 01 Sep 2024 16:16:22 +0000
Message-ID: <327446.rc1740156231@nixpkgs.nixlore.dev>
In-Reply-To: <327446@nixpkgs.nixlore.dev>
References: <327446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327446#discussion_r1740156231
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qwt/default.nix b/pkgs/development/python-modules/qwt/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pyqt6,
> +  qt6,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "qwt";
> +  version = "0.12.6";

```suggestion
  version = "0.12.7";
```
