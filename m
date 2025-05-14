From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.rtl8189es: 2024-01-21 -> 2025-04-29, linuxPackages.rtl8189fs: 2024-01-22 -> 2025-05-04
Date: Wed, 14 May 2025 23:35:40 +0000
Message-ID: <406218.c2881829540@nixpkgs.nixlore.dev>
In-Reply-To: <406218@nixpkgs.nixlore.dev>
References: <406218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406218#issuecomment-2881829540
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 2 packages failed to build:
> linuxKernel.packages.linux_5_10.rtl8189es
> linuxKernel.packages.linux_5_10.rtl8189fs

Kernel 5.10 is currently broken: https://hydra.nixos.org/build/296172798
EDIT: https://github.com/NixOS/nixpkgs/issues/403985
