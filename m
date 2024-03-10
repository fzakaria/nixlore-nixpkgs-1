From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: 2023.07.02 -> 2024.01
Date: Sun, 10 Mar 2024 02:27:44 +0000
Message-ID: <292757.c1987045641@nixpkgs.nixlore.dev>
In-Reply-To: <292757@nixpkgs.nixlore.dev>
References: <292757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292757#issuecomment-1987045641
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it needs to be done on U-Boot changes/upgrades, I checked that all AArch64 and armv7l outputs build.

So there seems to be nothing outright blocking this. Tested on enough varied platforms (amlogic, rockchip, rpi).
