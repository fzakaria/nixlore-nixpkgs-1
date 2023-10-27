From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: consolidate info on manual linux kernel configs
Date: Fri, 27 Oct 2023 13:22:23 +0000
Message-ID: <263056.rc1374569131@nixpkgs.nixlore.dev>
In-Reply-To: <263056.rc1373688352@nixpkgs.nixlore.dev>
References: <263056@nixpkgs.nixlore.dev> <263056.rc1373688352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263056#discussion_r1374569131
X-GitHub-Login: DanielSidhion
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

It's a slightly lower-level version of the example I added in the Nixpkgs section. I'll port the details regarding `modDirVersion` to keep it "backwards compatible", since some folks might have copied this example already.
