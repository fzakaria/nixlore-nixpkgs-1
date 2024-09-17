From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] framework-laptop-kmod: 0-unstable-2024-01-02 -> 0-unstable-2024-09-15
Date: Tue, 17 Sep 2024 15:23:14 +0000
Message-ID: <342294.c2356228254@nixpkgs.nixlore.dev>
In-Reply-To: <342294@nixpkgs.nixlore.dev>
References: <342294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342294#issuecomment-2356228254
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this as an issue with `pkgs.linuxPackages_latest` now referring to kernel 6.11 on stable, would love to see this merged.

Also, for anyone else getting this issue, I recommend sticking with 6.10 for now by setting this: 
```kernelPackages = pkgs.linuxPackagesFor (pkgs.linuxKernel.kernels.linux_6_10);```
