From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `linuxKernel.packages.linux_6_15.nvidia_x11_latest_open`
Date: Thu, 29 May 2025 13:49:57 +0000
Message-ID: <411829.c2919473004@nixpkgs.nixlore.dev>
In-Reply-To: <411829@nixpkgs.nixlore.dev>
References: <411829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411829#issuecomment-2919473004
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is an [issue](https://github.com/NVIDIA/open-gpu-kernel-modules/issues/840) about this in open-gpu-kernel-modules github. Tried the patches from CachyOS PKGBUILD but couldn't make it to work and had to rollback to kernel 6.14

I created a pr and the patch worked fine.
