From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.facedancer: 3.0.6 -> 3.1.0
Date: Mon, 13 Jan 2025 09:07:42 +0000
Message-ID: <373366.rc1912864919@nixpkgs.nixlore.dev>
In-Reply-To: <373366.patch.d167b1a014e9@nixpkgs.nixlore.dev>
References: <373366@nixpkgs.nixlore.dev> <373366.patch.d167b1a014e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373366#discussion_r1912864919
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/facedancer/default.nix b/pkgs/development/python-modules/facedancer/default.nix
> @@ -12,15 +12,15 @@
>  
>  buildPythonPackage rec {
>    pname = "facedancer";
> -  version = "3.0.6";
> +  version = "3.1.0";
>    pyproject = true;
>    disabled = pythonOlder "3.8";

Based on changelog, this should be changed to:
```suggestion
  disabled = pythonOlder "3.10";
```
