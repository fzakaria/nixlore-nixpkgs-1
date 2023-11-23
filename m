From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: consolidate info on manual linux kernel configs
Date: Thu, 23 Nov 2023 15:15:30 +0000
Message-ID: <263056.rc1403511297@nixpkgs.nixlore.dev>
In-Reply-To: <263056.patch.1d7ee9ff0901@nixpkgs.nixlore.dev>
References: <263056@nixpkgs.nixlore.dev> <263056.patch.1d7ee9ff0901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263056#discussion_r1403511297
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/README.md b/pkgs/os-specific/linux/kernel/README.md
> @@ -0,0 +1,27 @@
> +# How to add a new (major) version of the Linux kernel to Nixpkgs:
> +
> +1.  Copy the old Nix expression (e.g., `linux-2.6.21.nix`) to the new one (e.g., `linux-2.6.22.nix`) and update it.
> +
> +2.  Add the new kernel to the `kernels` attribute set in `linux-kernels.nix` (e.g., create an attribute `kernel_2_6_22`).
> +
> +3.  Now we’re going to update the kernel configuration. First unpack the kernel. Then for each supported platform (`i686`, `x86_64`, `uml`) do the following:

```suggestion
3.  Update the kernel configuration. First unpack the kernel. Then for each supported platform (`i686`, `x86_64`, `uml`) do the following:
```
