From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: consolidate info on manual linux kernel configs
Date: Fri, 27 Oct 2023 13:54:42 +0000
Message-ID: <263056.rc1374621206@nixpkgs.nixlore.dev>
In-Reply-To: <263056.rc1373666908@nixpkgs.nixlore.dev>
References: <263056@nixpkgs.nixlore.dev> <263056.rc1373666908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263056#discussion_r1374621206
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/linux.section.md b/doc/builders/packages/linux.section.md
> @@ -39,3 +42,33 @@ How to add a new (major) version of the Linux kernel to Nixpkgs:
>  4.  Test building the kernel: `nix-build -A linuxKernel.kernels.kernel_2_6_22`. If it compiles, ship it! For extra credit, try booting NixOS with it.
>  
>  5.  It may be that the new kernel requires updating the external kernel modules and kernel-dependent packages listed in the `linuxPackagesFor` function in `linux-kernels.nix` (such as the NVIDIA drivers, AUFS, etc.). If the updated packages aren’t backwards compatible with older kernels, you may need to keep the older versions around.

I'm afraid we might have to wait for the PR to be merged before we add a pinned GitHub URL, because this PR is the one that generates the new `README.md` file :smiling_face_with_tear:
