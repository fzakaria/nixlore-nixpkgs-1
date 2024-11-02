From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmlinux-to-elf: init at 0-unstable-2024-07-20
Date: Sat, 02 Nov 2024 11:44:06 +0000
Message-ID: <349055.rc1826553628@nixpkgs.nixlore.dev>
In-Reply-To: <349055.rc1826348042@nixpkgs.nixlore.dev>
References: <349055@nixpkgs.nixlore.dev> <349055.rc1826348042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349055#discussion_r1826553628
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmlinux-to-elf/package.nix b/pkgs/by-name/vm/vmlinux-to-elf/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    description = "Tool to recover a fully analyzable .ELF from a raw kernel, through extracting the kernel symbol table";
> +    homepage = "https://github.com/marin-m/vmlinux-to-elf";
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "vmlinux-to-elf";

Please take a look at the other packages I'm trying to init to see if there are any other changes needed.
They will be all used as runtime dependencies for binwalk.
