From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.wgpu-py: 0.21.1 -> 0.22.2
Date: Sun, 11 May 2025 04:04:46 +0000
Message-ID: <402163.rc2083389967@nixpkgs.nixlore.dev>
In-Reply-To: <402163.patch.cbec98198257@nixpkgs.nixlore.dev>
References: <402163@nixpkgs.nixlore.dev> <402163.patch.cbec98198257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402163#discussion_r2083389967
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wgpu-py/default.nix b/pkgs/development/python-modules/wgpu-py/default.nix
> @@ -27,24 +27,26 @@
> [...]
> +  pypng,
>    pytest,
>    ruff,
>    trio,
>  
>    # passthru
> -  wgpu-py,
> +  pkgs,

```suggestion
  runCommandNoCC
```
