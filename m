From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Sun, 02 Feb 2025 23:45:30 +0000
Message-ID: <376800.rc1938620437@nixpkgs.nixlore.dev>
In-Reply-To: <376800.patch.b19d0f6d3d46@nixpkgs.nixlore.dev>
References: <376800@nixpkgs.nixlore.dev> <376800.patch.b19d0f6d3d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800#discussion_r1938620437
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix

Tested with `nix-build -A nixosTests.grub` ✅
