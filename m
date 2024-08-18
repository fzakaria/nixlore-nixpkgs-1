From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Sun, 18 Aug 2024 12:15:32 +0000
Message-ID: <334715.rc1720963478@nixpkgs.nixlore.dev>
In-Reply-To: <334715.patch.583552a05830@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev> <334715.patch.583552a05830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#discussion_r1720963478
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph/default.nix b/pkgs/development/python-modules/langgraph/default.nix
> @@ -21,7 +26,7 @@
>  
>  buildPythonPackage rec {
>    pname = "langgraph";
> -  version = "0.1.9";
> +  version = "0.2.4";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.10";

```suggestion
  disabled = pythonOlder "3.9";
```
https://github.com/langchain-ai/langgraph/blob/a16a33806c60e80be1fb64b54f2e5835f6080c01/libs/langgraph/pyproject.toml#L11
