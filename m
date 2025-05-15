From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.llama-parse: fix missing deps
Date: Thu, 15 May 2025 19:05:23 +0000
Message-ID: <407418.rc2091805169@nixpkgs.nixlore.dev>
In-Reply-To: <407418.patch.56fc64a3989e@nixpkgs.nixlore.dev>
References: <407418@nixpkgs.nixlore.dev> <407418.patch.56fc64a3989e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407418#discussion_r2091805169
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-parse/default.nix b/pkgs/development/python-modules/llama-parse/default.nix
> @@ -22,7 +23,10 @@ buildPythonPackage rec {
>  
>    build-system = [ poetry-core ];
>  
> -  dependencies = [ llama-index-core ];
> +  dependencies = [
> +    llama-cloud-services
> +    llama-index-core

```suggestion
```
Upstream doesn't list it as a dependency.
