From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RD image overlaps OS image
Date: Tue, 06 Aug 2024 11:48:27 +0000
Message-ID: <295660.c2271099147@nixpkgs.nixlore.dev>
In-Reply-To: <295660@nixpkgs.nixlore.dev>
References: <295660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295660#issuecomment-2271099147
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try upgrading Tow-Boot to the most recent version https://github.com/Tow-Boot/Tow-Boot/releases/tag/release-2023.07-007 which includes https://github.com/Tow-Boot/U-Boot/pull/3. This may fix the issue.

Alternatively, I've been booting my Pinebook Pro with EFI successfully. Tow-Boot does support EFI out of the box and installing GRUB or systemd-boot on an EFI System Partition just works. I've also used https://github.com/NixOS/nixpkgs/pull/324419 and https://github.com/fpletz/nixpkgs/commit/190fcc5a73dc6295e4ac701ef1ee4b5928e80754 to get a compressed linux kernel that supports EFI.
