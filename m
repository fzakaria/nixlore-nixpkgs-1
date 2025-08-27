From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Wed, 27 Aug 2025 02:28:21 +0000
Message-ID: <393287.rc2302687721@nixpkgs.nixlore.dev>
In-Reply-To: <393287.patch.c0dcc49d242d@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.patch.c0dcc49d242d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2302687721
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -692,17 +748,28 @@ in
>        '';
>  
>        # Xen Bootspec extension. This extension allows NixOS bootloaders to
> -      # fetch the `xen.efi` path and access the `cfg.bootParams` option.
> +      # fetch the dom0 kernel paths and access the `cfg.boot.params` option.
>        bootspec.extensions = {
> +        # Bootspec extension v1 is deprecated, and will be removed in 25.11

```suggestion
        # Bootspec extension v1 is deprecated, and will be removed in 26.05
```
We're in 25.11 already.
