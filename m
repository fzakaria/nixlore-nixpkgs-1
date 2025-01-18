From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Sat, 18 Jan 2025 09:00:03 +0000
Message-ID: <374753.c2599637060@nixpkgs.nixlore.dev>
In-Reply-To: <374753@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#issuecomment-2599637060
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping @NixOS/xen-project 

I still have to iron out these errors from format checks, meanwhile, as this is also discussed on William's original PR, should we skip the arm/aarch64 architectures for now? I can't imagine if PvhGrub is useful here in Nixpkgs if we don't have the hypervisor itself working properly. (Maybe after #345217?)
