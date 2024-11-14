From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmlinux-to-elf: init at 0-unstable-2024-07-20
Date: Thu, 14 Nov 2024 16:43:25 +0000
Message-ID: <355647.rc1842568285@nixpkgs.nixlore.dev>
In-Reply-To: <355647.rc1842526503@nixpkgs.nixlore.dev>
References: <355647@nixpkgs.nixlore.dev> <355647.rc1842526503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355647#discussion_r1842568285
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmlinux-to-elf/package.nix b/pkgs/by-name/vm/vmlinux-to-elf/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/marin-m/vmlinux-to-elf";
> +    description = "Converts a vmlinux/vmlinuz/bzImage/zImage kernel image to an ELF file";
> +    mainProgram = "vmlinux-to-elf";
> +
> +    license = lib.licenses.gpl3;
> +    platforms = lib.platforms.all;

Just came across https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md and it says meta.platforms doesn't have to be set, so just removed it.
