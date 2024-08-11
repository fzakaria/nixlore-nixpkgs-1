From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to boot on Raspberry Pi 3 from nixos-sd-image-24.11pre664135.5e0ca22929f3-aarch64-linux.img.zst
Date: Sun, 11 Aug 2024 11:33:19 +0000
Message-ID: <333865.c2282727576@nixpkgs.nixlore.dev>
In-Reply-To: <333865@nixpkgs.nixlore.dev>
References: <333865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333865#issuecomment-2282727576
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken between U-Boot 2024.07-rc2 and U-Boot 2024.07-rc3. Checking [this](https://github.com/u-boot/u-boot/compare/v2024.07-rc2...v2024.07-rc3) range of commits next, as well as the latest release candidate.
