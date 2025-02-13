From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxManualConfig: keep *.dtsi in dev output
Date: Thu, 13 Feb 2025 09:28:22 +0000
Message-ID: <379794.c2656007778@nixpkgs.nixlore.dev>
In-Reply-To: <379794@nixpkgs.nixlore.dev>
References: <379794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379794#issuecomment-2656007778
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Directory scripts/dtc/include-prefixes take responsible for compiling out-of-tree dts.

Nixos have a device-tree module utilizing this directoy in linux^dev for compiling dtbo.
https://github.com/NixOS/nixpkgs/blob/67669fe70878ac0fe51f6bdc0f06438cf60d4ac6/nixos/modules/hardware/device-tree.nix#L81

So why not keeping the *.dtsi file for compiling dtb.
