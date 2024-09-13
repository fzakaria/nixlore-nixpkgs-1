From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpt4all-bindings: init at version 3.2.1
Date: Fri, 13 Sep 2024 05:41:34 +0000
Message-ID: <340717.rc1758212526@nixpkgs.nixlore.dev>
In-Reply-To: <340717.r2302159797@nixpkgs.nixlore.dev>
References: <340717@nixpkgs.nixlore.dev> <340717.r2302159797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340717#discussion_r1758212526
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt4all-bindings/default.nix b/pkgs/development/python-modules/gpt4all-bindings/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    '';
> +  };
> +in
> +buildPythonPackage {
> +  pname = "gpt4all-bindings";
> +  inherit (basepkg) src version;
> +  sourceRoot = "${basepkg.src.name}/gpt4all-bindings/python";
> +  pyproject = false;

```suggestion
  pyproject = true;
```
A typical python package with setup.py.

https://github.com/nomic-ai/gpt4all/tree/main/gpt4all-bindings/python
