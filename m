From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib.systems.inspect:_isEfi_=E2=86=92_hasEfi_ren?= =?utf-8?q?ame?=
Date: Fri, 27 Oct 2023 07:23:43 +0000
Message-ID: <263711.rc1374170877@nixpkgs.nixlore.dev>
In-Reply-To: <263711.patch.2f76cfe3ee08@nixpkgs.nixlore.dev>
References: <263711@nixpkgs.nixlore.dev> <263711.patch.2f76cfe3ee08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263711#discussion_r1374170877
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -1,5 +1,20 @@
> [...]
> +
> +Some common issues when packaging software for UEFI environments:
> +
> +- Compilers doesn't know about UEFI as a proper target, except recently in LLVM (https://reviews.llvm.org/D131594).
> +
> +  Most software will offer way to compile UEFI software as it was compiled for the host system (not the UEFI host system) which will either confuse nixpkgs, you or will be a hack.
> +
> +  Example of such software to learn about how they do it are GNU GRUB (GNU-EFI), systemd-boot (elf2efi) and EDK2 firmware (bespoke build scripts)

s/Example/Examples/
