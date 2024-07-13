From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: support ista_ecotrend component
Date: Sat, 13 Jul 2024 08:15:35 +0000
Message-ID: <326492.rc1676783848@nixpkgs.nixlore.dev>
In-Reply-To: <326492.r2176190880@nixpkgs.nixlore.dev>
References: <326492@nixpkgs.nixlore.dev> <326492.r2176190880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326492#discussion_r1676783848
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjson/default.nix b/pkgs/development/python-modules/pyjson/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  doCheck = false; # no tests
> +
> +  pythonImportsCheck = [ "pyjson" ];
> +
> +  meta = {
> +    changelog = "https://github.com/leeyoshinari/Small_Tool/releases/tag/${version}";
> +    description = "Compare the similarities between two JSONs";
> +    homepage = "https://github.com/leeyoshinari/Small_Tool";

could be
```suggestion
    homepage = "https://github.com/leeyoshinari/Small_Tool/tree/master/pyjson";
```
but that's optional.
