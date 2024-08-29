From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] slither-analyzer: 0.10.3 -> 0.10.4 | python312Packages.web3: 6.5.0 -> 6.20.3 | python312Packages.pyunormalize: init at 15.1.0 | python312Packages.prettytable: 3.10.1 -> 3.10.2
Date: Thu, 29 Aug 2024 08:03:22 +0000
Message-ID: <337542.rc1735757567@nixpkgs.nixlore.dev>
In-Reply-To: <337542.patch.f5717129a1ff@nixpkgs.nixlore.dev>
References: <337542@nixpkgs.nixlore.dev> <337542.patch.f5717129a1ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337542#discussion_r1735757567
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slither-analyzer/package.nix b/pkgs/by-name/sl/slither-analyzer/package.nix
> @@ -1,45 +1,39 @@
> [...]
> +python3Packages.buildPythonApplication rec {
>    pname = "slither-analyzer";
> -  version = "0.10.3";
> +  version = "0.10.4";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.8";
> +  disabled = python3Packages.pythonOlder "3.8";

Can be removed as it's no longer a module.

```suggestion
```
