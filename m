From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.hcloud: 2.3.0 -> 2.4.0
Date: Sun, 23 Mar 2025 14:01:54 +0000
Message-ID: <392376.rc2009125682@nixpkgs.nixlore.dev>
In-Reply-To: <392376.patch.b2f595244634@nixpkgs.nixlore.dev>
References: <392376@nixpkgs.nixlore.dev> <392376.patch.b2f595244634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392376#discussion_r2009125682
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hcloud/default.nix b/pkgs/development/python-modules/hcloud/default.nix
> @@ -13,14 +13,14 @@
>  
>  buildPythonPackage rec {
>    pname = "hcloud";
> -  version = "2.3.0";
> +  version = "2.4.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
