From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel: Support for Snapdragon X Elite based devices
Date: Thu, 14 Aug 2025 06:23:04 +0000
Message-ID: <399704.c3187115088@nixpkgs.nixlore.dev>
In-Reply-To: <399704@nixpkgs.nixlore.dev>
References: <399704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399704#issuecomment-3187115088
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Describe the bug
> 
> Current versions of the Linux kernel do not support running on the Snapdragon X Elite based devices.

The Linux kernel actually supports Snapdragon X Elite since (IIRC) 6.11. In november 2024 my T14s was running `linuxPackages_latest` with some additional kernel configuration and boot parameters: https://discourse.nixos.org/t/configuration-for-thinkpad-t14s-gen-6-snapdragon-x-elite-x1e-78-100/56389

> Download Nixos ARM64 ISO image and attempt to boot on any of the Snapdragon X Elite based device (e.g. Lenovo Thinkpad X13s.)

Small remark: the X13s has a Snapdragon 8cx Gen 3 which is not Elite.
