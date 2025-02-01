From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Sat, 01 Feb 2025 22:39:15 +0000
Message-ID: <376800.rc1938358368@nixpkgs.nixlore.dev>
In-Reply-To: <376800.patch.b19d0f6d3d46@nixpkgs.nixlore.dev>
References: <376800@nixpkgs.nixlore.dev> <376800.patch.b19d0f6d3d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800#discussion_r1938358368
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/incus/incus-virtual-machine-image.nix b/nixos/maintainers/scripts/incus/incus-virtual-machine-image.nix

Tested with `nix-build nixos/release.nix -A incusVirtualMachineImage.x86_64-linux` ✅
