From: "Faustrox" <Faustrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `linuxKernel.packages.linux_6_15.nvidia_x11_latest_open`
Date: Wed, 28 May 2025 19:39:46 +0000
Message-ID: <411829.c2917416118@nixpkgs.nixlore.dev>
In-Reply-To: <411829@nixpkgs.nixlore.dev>
References: <411829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411829#issuecomment-2917416118
X-GitHub-Login: Faustrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an [issue](https://github.com/NVIDIA/open-gpu-kernel-modules/issues/840) about this in open-gpu-kernel-modules github. Tried the patches from CachyOS PKGBUILD but couldn't make it to work and had to rollback to kernel 6.14
