From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Wed, 07 May 2025 07:13:13 +0000
Message-ID: <404715.rc2076959569@nixpkgs.nixlore.dev>
In-Reply-To: <404715.rc2076353769@nixpkgs.nixlore.dev>
References: <404715@nixpkgs.nixlore.dev> <404715.rc2076353769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404715#discussion_r2076959569
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -87,6 +88,12 @@
>    bpftools,
>    libbpf,
>  
> +  # vmlinux.h file containing the kernel's BTF information,
> +  # used throughout systemd's BPF programs.
> +  # When building systemd for a customized kernel, you'll want

Good point. Didn't notice that when writing it.
