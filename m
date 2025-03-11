From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Tue, 11 Mar 2025 13:13:42 +0000
Message-ID: <382551.rc1989246492@nixpkgs.nixlore.dev>
In-Reply-To: <382551.patch.1e95f5e24c70@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev> <382551.patch.1e95f5e24c70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551#discussion_r1989246492
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-textarea/default.nix b/pkgs/development/python-modules/textual-textarea/default.nix
> @@ -1,21 +1,27 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "textual-textarea";
>    version = "0.15.0";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.8";
> +  disabled = pythonOlder "3.9";

```suggestion
```
I would just get rid of this honestly.
