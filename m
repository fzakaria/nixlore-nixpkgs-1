From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syslinux: fix submodule clone
Date: Mon, 03 Jun 2024 19:33:20 +0000
Message-ID: <316878.rc1624949039@nixpkgs.nixlore.dev>
In-Reply-To: <316878.patch.bc3c8b1be829@nixpkgs.nixlore.dev>
References: <316878@nixpkgs.nixlore.dev> <316878.patch.bc3c8b1be829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316878#discussion_r1624949039
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
> @@ -10,17 +11,27 @@
>  , python3
>  }:
>  
> +let
> +  gnu-efi-src = fetchFromGitHub {
> +    owner = "ncroxon";
> +    repo = "gnu-efi";
> +    # see 363d61c4f112b972649b19d67e96b9321f738f00 in syslinux

```suggestion
    # see 363d61c4f112b972649b19d67e96b9321f738f00 in syslinux
    # https://repo.or.cz/syslinux.git/commitdiff/363d61c4f112b972649b19d67e96b9321f738f00
```
