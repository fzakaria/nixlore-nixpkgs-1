From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd: 14.0 -> 14.1
Date: Fri, 26 Jul 2024 14:27:55 +0000
Message-ID: <330069.rc1693175443@nixpkgs.nixlore.dev>
In-Reply-To: <330069.patch.43fb06aa9299@nixpkgs.nixlore.dev>
References: <330069@nixpkgs.nixlore.dev> <330069.patch.43fb06aa9299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330069#discussion_r1693175443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libelf.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libelf.nix
> @@ -16,7 +16,7 @@ mkDerivation {
>      "sys/sys/elf64.h"
>      "sys/sys/elf_common.h"
>    ];
> -  buildInputs = [ ];
> +  #buildInputs = [ ];

```suggestion
```
