From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821cu: unstable-2024-09-27 -> unstable-2025-05-08
Date: Sun, 25 May 2025 00:33:16 +0000
Message-ID: <410667.c2907525799@nixpkgs.nixlore.dev>
In-Reply-To: <410667@nixpkgs.nixlore.dev>
References: <410667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410667#issuecomment-2907525799
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 1 package failed to build:
> 
>     * linuxKernel.packages.linux_5_4.rtl8821cu

Linux 5.4 is [currently broken on aarch64](https://hydra.nixos.org/build/298183913)
