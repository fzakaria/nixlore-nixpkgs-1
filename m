From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.veikk-linux-driver: fix build
Date: Sat, 24 May 2025 23:11:47 +0000
Message-ID: <410649.c2907349727@nixpkgs.nixlore.dev>
In-Reply-To: <410649@nixpkgs.nixlore.dev>
References: <410649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410649#issuecomment-2907349727
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 1 package failed to build:
> 
>     * linuxKernel.packages.linux_5_4.veikk-linux-driver

Linux 5.4 is [currently broken on aarch64](https://hydra.nixos.org/build/298183913)
