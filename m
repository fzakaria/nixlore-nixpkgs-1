From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.kernels.linux_5_10
Date: Wed, 07 May 2025 16:58:49 +0000
Message-ID: <403985.c2859352230@nixpkgs.nixlore.dev>
In-Reply-To: <403985@nixpkgs.nixlore.dev>
References: <403985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403985#issuecomment-2859352230
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OF_OVERLAY is probably useless for x86_64 builds

[Linux Kernel v5.10 for `aarch64` seems unaffected](https://hydra.nixos.org/build/296172797), so it might be a viable workaround to disable `OF_OVERLAY` only for v5.10 and only on `x86_64`.

> getting such people to upgrade is probably even better, but that's not my choice

I fear there will be a couple of stable users that need older kernels for one reason or another.  In my case: I'm using hardware that is not supported by newer kernels.
