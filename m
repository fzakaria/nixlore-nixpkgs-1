From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: 2024.07 -> 2024.10
Date: Sat, 12 Oct 2024 17:31:43 +0000
Message-ID: <347188.c2408636850@nixpkgs.nixlore.dev>
In-Reply-To: <347188@nixpkgs.nixlore.dev>
References: <347188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347188#issuecomment-2408636850
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested booting (all cross-compiled):
* `ubootRaspberryPi2`: needed to add device tree to firmware partition, this requirement was added in 2024.07.
* `ubootRock64v2`
* `ubootRockPro64`: needed to reset saved environment to get it to boot properly from a SATA SSD
* `ubootOdroidC2`
* `ubootOdroidXU3`: loads the correct device tree and Ethernet works, both of which were broken in 2023.07.02, the last version I tested
