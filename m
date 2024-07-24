From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Wed, 24 Jul 2024 08:11:25 +0000
Message-ID: <325541.rc1689339280@nixpkgs.nixlore.dev>
In-Reply-To: <325541.patch.e59da3448255@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.patch.e59da3448255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1689339280
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyicumessageformat/default.nix b/pkgs/development/python-modules/pyicumessageformat/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ pname ];
> +
> +  meta = with lib; {
> +    description = "An unopinionated Python3 parser for ICU MessageFormat";

```suggestion
    description = "Unopinionated Python3 parser for ICU MessageFormat";
```
https://github.com/NixOS/nixpkgs/blob/3836c3482484025821c9a55ca3db45c204ea5646/pkgs/README.md?plain=1#L378
