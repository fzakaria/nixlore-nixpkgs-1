From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.wgpu-py: 0.21.1 -> 0.22.2
Date: Sun, 11 May 2025 10:04:07 +0000
Message-ID: <402163.rc2083473696@nixpkgs.nixlore.dev>
In-Reply-To: <402163.patch.cbec98198257@nixpkgs.nixlore.dev>
References: <402163@nixpkgs.nixlore.dev> <402163.patch.cbec98198257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402163#discussion_r2083473696
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wgpu-py/default.nix b/pkgs/development/python-modules/wgpu-py/default.nix
> @@ -96,66 +98,62 @@ buildPythonPackage rec {
> [...]
>      pytest
>      ruff
>      trio
>    ];
>  
> -  # Tests break due to sandboxing on everything except darwin
> -  # Prefer to run them in passthru
> +  # Tests break due in Linux CI due to wgpu being unable to find any adapters.

```suggestion
  # Tests break in Linux CI due to wgpu being unable to find any adapters.
```
