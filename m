From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pwndbg: 2022.12.19 -> 2024.02.14
Date: Mon, 08 Apr 2024 05:18:45 +0000
Message-ID: <302057.rc1555235451@nixpkgs.nixlore.dev>
In-Reply-To: <302057@nixpkgs.nixlore.dev>
References: <302057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302057#discussion_r1555235451
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwndbg/0001-disable-architectures-requiring-capstone-5.patch b/pkgs/development/python-modules/pwndbg/0001-disable-architectures-requiring-capstone-5.patch
> @@ -0,0 +1,29 @@
> [...]
> +@@ -39,8 +39,9 @@ CapstoneArch = {
> +     "powerpc": CS_ARCH_PPC,
> +     "mips": CS_ARCH_MIPS,
> +     "sparc": CS_ARCH_SPARC,
> +-    "rv32": CS_ARCH_RISCV,
> +-    "rv64": CS_ARCH_RISCV,
> ++    # Specify a number that doesn't map to a Capstone constant.
> ++    "rv32": 99999,

Can't wait for this to work!
