From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidriff: init at 0.6.2
Date: Wed, 10 Apr 2024 09:04:45 +0000
Message-ID: <302963.rc1559105227@nixpkgs.nixlore.dev>
In-Reply-To: <302963@nixpkgs.nixlore.dev>
References: <302963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302963#discussion_r1559105227
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyhidra/package.nix b/pkgs/by-name/py/pyhidra/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  makeWrapperArgs = [
> +    "--set GHIDRA_INSTALL_DIR ${ghidra}/lib/ghidra"
> +  ];
> +
> +  pythonImportsCheck = [ "pyhidra" ];
> +
> +  meta = with lib; {
> +    description = "Pyhidra is a Python library that provides direct access to the Ghidra API within a native CPython interpreter using jpype";

```suggestion
    description = "A Python library that provides direct access to the Ghidra API within a native CPython interpreter using jpype";
```
