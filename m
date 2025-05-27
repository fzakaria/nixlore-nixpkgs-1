From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.openafs: Patch for Linux kernel 6.15
Date: Tue, 27 May 2025 23:49:12 +0000
Message-ID: <411334.c2914455550@nixpkgs.nixlore.dev>
In-Reply-To: <411334@nixpkgs.nixlore.dev>
References: <411334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411334#issuecomment-2914455550
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 1 package failed to build:
> 
>     * linuxKernel.packages.linux_5_4.openafs (linuxKernel.packages.linux_5_4.openafs_1_8)

Linux 5.4 is [currently broken on aarch64](https://hydra.nixos.org/build/298183913)

> Apply these patches from upstream Gerrit to fix building with Linux kernel 6.15:
> 
> https://gerrit.openafs.org/#/q/topic:linux-6.15

~~It looks like the patches are likely to change in the future, so could you please [vendor them](https://github.com/NixOS/nixpkgs/tree/master/pkgs#vendoring-patches)?~~ This doesn't seem like an issue with gerrit revisions.
