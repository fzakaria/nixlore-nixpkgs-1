From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.whirlpool-sixth-sense: 0.18.8 -> 0.18.9
Date: Mon, 10 Jun 2024 23:28:49 +0000
Message-ID: <318886.rc1633957994@nixpkgs.nixlore.dev>
In-Reply-To: <318886.patch.b82df8816363@nixpkgs.nixlore.dev>
References: <318886@nixpkgs.nixlore.dev> <318886.patch.b82df8816363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318886#discussion_r1633957994
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix b/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "whirlpool-sixth-sense";
> -  version = "0.18.8";
> +  version = "0.18.9";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.11";
```
