From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.humanize: 4.10.0 -> 4.11.0
Date: Sun, 06 Oct 2024 07:57:39 +0000
Message-ID: <346786.rc1788955218@nixpkgs.nixlore.dev>
In-Reply-To: <346786.patch.18a1033fc8fa@nixpkgs.nixlore.dev>
References: <346786@nixpkgs.nixlore.dev> <346786.patch.18a1033fc8fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346786#discussion_r1788955218
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/humanize/default.nix b/pkgs/development/python-modules/humanize/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage rec {
>    pname = "humanize";
> -  version = "4.10.0";
> +  version = "4.11.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
