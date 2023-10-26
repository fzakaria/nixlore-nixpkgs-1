From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: consolidate info on manual linux kernel configs
Date: Thu, 26 Oct 2023 19:02:18 +0000
Message-ID: <263056.rc1373686118@nixpkgs.nixlore.dev>
In-Reply-To: <263056.patch.1d7ee9ff0901@nixpkgs.nixlore.dev>
References: <263056@nixpkgs.nixlore.dev> <263056.patch.1d7ee9ff0901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263056#discussion_r1373686118
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
> @@ -102,45 +102,15 @@ pkgs.linux_latest.override {
> [...]
> -```ShellSession
> -$ nix-shell '<nixpkgs>' -A linuxKernel.kernels.linux_X_Y.configEnv
> -$ unpackPhase
> -$ cd linux-*
> -$ make nconfig
> -```
> -
>  ## Developing kernel modules {#sec-linux-config-developing-modules}

This should whole section should also go the the Nixpkgs manual. We probably should leave the the section intact since we can't do anchor-level redirects yet.
