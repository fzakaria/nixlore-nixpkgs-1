From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: consolidate info on manual linux kernel configs
Date: Thu, 23 Nov 2023 15:20:03 +0000
Message-ID: <263056.rc1403516220@nixpkgs.nixlore.dev>
In-Reply-To: <263056.patch.1d7ee9ff0901@nixpkgs.nixlore.dev>
References: <263056@nixpkgs.nixlore.dev> <263056.patch.1d7ee9ff0901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263056#discussion_r1403516220
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
> @@ -2,40 +2,125 @@
> [...]
>    ++ pkgs.lib.optional (!kernel.features ? iwlwifi) kernelPackages.iwlwifi
>    ++ ...;
>  ```
>  
> -How to add a new (major) version of the Linux kernel to Nixpkgs:
> +:::
> +
> +If you are using a kernel packaged in Nixpkgs, you can customize it by overriding its arguments. For details on how each argument affects the generated kernel, refer to [the source](https://github.com/NixOS/nixpkgs/blob/f9d4f5f23ce7ccb7ad91d6d2150e367baf7014f6/pkgs/os-specific/linux/kernel/generic.nix) for `pkgs.buildLinux`.

```suggestion
If you are using a kernel packaged in Nixpkgs, you can customize it by overriding its arguments. For details on how each argument affects the generated kernel, refer to [the `pkgs.buildLinux` source code](https://github.com/NixOS/nixpkgs/blob/f9d4f5f23ce7ccb7ad91d6d2150e367baf7014f6/pkgs/os-specific/linux/kernel/generic.nix).
```
