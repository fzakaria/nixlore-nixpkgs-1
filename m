From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Tue, 05 Mar 2024 08:32:36 +0000
Message-ID: <292667.c1978213170@nixpkgs.nixlore.dev>
In-Reply-To: <292667@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#issuecomment-1978213170
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, this combination of rkbin, uboot and tlp boots the kernel from NVME on orangepi5plus: https://git.jakstys.lt/motiejus/config/src/commit/8d0031e6916f8e4fb812eb61ee13f3f205d21cce/hacks/orangepi5plus/uboot/default.nix

I am working to get NixOS to mount the root filesystem, but I believe it's a problem way higher up the stack and thus out of scope of your PR.
