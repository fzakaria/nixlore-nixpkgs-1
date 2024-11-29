From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.meilisearch: 0.31.6 -> 0.32.0
Date: Fri, 29 Nov 2024 14:00:53 +0000
Message-ID: <359974.rc1863567951@nixpkgs.nixlore.dev>
In-Reply-To: <359974.patch.dfb444b1a350@nixpkgs.nixlore.dev>
References: <359974@nixpkgs.nixlore.dev> <359974.patch.dfb444b1a350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359974#discussion_r1863567951
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meilisearch/default.nix b/pkgs/development/python-modules/meilisearch/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "meilisearch";
> -  version = "0.31.6";
> +  version = "0.32.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
