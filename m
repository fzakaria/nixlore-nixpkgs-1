From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.asf-search: 8.0.1 -> 8.1.1
Date: Sat, 18 Jan 2025 14:17:25 +0000
Message-ID: <374646.rc1921074514@nixpkgs.nixlore.dev>
In-Reply-To: <374646.patch.a1442ce6b06b@nixpkgs.nixlore.dev>
References: <374646@nixpkgs.nixlore.dev> <374646.patch.a1442ce6b06b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374646#discussion_r1921074514
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asf-search/default.nix b/pkgs/development/python-modules/asf-search/default.nix
> @@ -20,7 +20,7 @@
>  
>  buildPythonPackage rec {
>    pname = "asf-search";
> -  version = "8.0.1";
> +  version = "8.1.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
