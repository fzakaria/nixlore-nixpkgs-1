From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.bandit: 1.7.10 -> 1.8.0
Date: Wed, 01 Jan 2025 01:11:25 +0000
Message-ID: <361136.rc1900303264@nixpkgs.nixlore.dev>
In-Reply-To: <361136.patch.4b72571dcc6e@nixpkgs.nixlore.dev>
References: <361136@nixpkgs.nixlore.dev> <361136.patch.4b72571dcc6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361136#discussion_r1900303264
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bandit/default.nix b/pkgs/development/python-modules/bandit/default.nix
> @@ -12,14 +12,14 @@
>  
>  buildPythonPackage rec {
>    pname = "bandit";
> -  version = "1.7.10";
> +  version = "1.8.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
