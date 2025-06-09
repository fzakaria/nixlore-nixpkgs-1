From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pdfminer-six: 20240706 -> 20250506
Date: Mon, 09 Jun 2025 02:09:07 +0000
Message-ID: <409226.rc2134925998@nixpkgs.nixlore.dev>
In-Reply-To: <409226.rc2134862338@nixpkgs.nixlore.dev>
References: <409226@nixpkgs.nixlore.dev> <409226.rc2134862338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409226#discussion_r2134925998
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfminer-six/default.nix b/pkgs/development/python-modules/pdfminer-six/default.nix
> @@ -2,53 +2,41 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "pdfminer-six";
> -  version = "20240706";
> +  version = "20250506";
>    pyproject = true;
> -
>    disabled = pythonOlder "3.8";

```
$ rg 'pythonOlder "3.[1-9]"' -l | wc -l
3715
```

rather than fix these one review cycle at at time i invite you to consider a treewide
