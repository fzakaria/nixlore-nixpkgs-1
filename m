From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] uboot: alias board-specific raspberry pi aarch64 builds to generic build
Date: Thu, 06 Nov 2025 09:17:29 +0000
Message-ID: <396156.c3496084124@nixpkgs.nixlore.dev>
In-Reply-To: <396156@nixpkgs.nixlore.dev>
References: <396156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396156#issuecomment-3496084124
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please squash the two commits into one?
Also I think
```
ubootRaspberryPiArm64: init

Add a single build of U-Boot supporting all armv8 based Raspberry Pi variants, such as the RPi 4 model B, in AArch64 (64-bit) mode.
See: https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html
```
as the commit message would be better. What do you think?
