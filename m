From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pdfminer-six: 20240706 -> 20250506
Date: Mon, 09 Jun 2025 00:01:16 +0000
Message-ID: <409226.rc2134862338@nixpkgs.nixlore.dev>
In-Reply-To: <409226.patch.2747c473cc38@nixpkgs.nixlore.dev>
References: <409226@nixpkgs.nixlore.dev> <409226.patch.2747c473cc38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409226#discussion_r2134862338
X-GitHub-Login: SuperSandro2000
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

```suggestion
```
we don't support such old versions anyway
