From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynitrokey: 0.4.40 -> 0.4.42
Date: Sat, 18 Nov 2023 10:51:37 +0000
Message-ID: <265789.rc1398187276@nixpkgs.nixlore.dev>
In-Reply-To: <265789.patch.a3c12b75e543@nixpkgs.nixlore.dev>
References: <265789@nixpkgs.nixlore.dev> <265789.patch.a3c12b75e543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265789#discussion_r1398187276
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pynitrokey/default.nix b/pkgs/tools/security/pynitrokey/default.nix
> @@ -1,64 +1,77 @@
> [...]
> +    nethsm
>      importlib-metadata
>    ];
>  
>    nativeBuildInputs = [
>      flit-core
> -    pythonRelaxDepsHook
> +    installShellFiles

```suggestion
    pythonRelaxDepsHook
    installShellFiles
```
