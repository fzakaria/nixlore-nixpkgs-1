From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: consolidate info on manual linux kernel configs
Date: Thu, 26 Oct 2023 19:03:25 +0000
Message-ID: <263056.rc1373688352@nixpkgs.nixlore.dev>
In-Reply-To: <263056.patch.1d7ee9ff0901@nixpkgs.nixlore.dev>
References: <263056@nixpkgs.nixlore.dev> <263056.patch.1d7ee9ff0901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263056#discussion_r1373688352
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
> @@ -102,45 +102,15 @@ pkgs.linux_latest.override {
> [...]
> -  version = "${baseKernel.version}-custom";
> -  configfile = ./my_kernel_config;
> -  allowImportFromDerivation = true;
> -}
> -```
> -
> -::: {.note}
> -The build will fail if `modDirVersion` does not match the source's `kernel.release` file,

This seems now gone. If it's still valid we should keep it in the appropriate context.
