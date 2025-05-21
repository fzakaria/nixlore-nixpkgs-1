From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Wed, 21 May 2025 15:25:30 +0000
Message-ID: <408387.rc2100580323@nixpkgs.nixlore.dev>
In-Reply-To: <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev> <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#discussion_r2100580323
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -4,6 +4,7 @@
> 
>  - Added `allowVariants` to gate availability of package sets like `pkgsLLVM`, `pkgsMusl`, `pkgsZig`, etc.
> +- Added secure boot support to the limine NixOS module.

```suggestion
- Secure boot support can now be enabled for the Limine bootloader through {option}`boot.loader.limine.secureBoot.enable`. Bootloader install script signs the bootloader, and kernels are hashed during system rebuild and written to a config. This allows Limine to boot only the kernels installed through NixOS system.
```
