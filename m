From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: 2023.07.02 -> 2024.01
Date: Tue, 05 Mar 2024 02:27:38 +0000
Message-ID: <292757.c1977833709@nixpkgs.nixlore.dev>
In-Reply-To: <292757@nixpkgs.nixlore.dev>
References: <292757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292757#issuecomment-1977833709
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what its worth, I did some testing recently of 2024.01 using a slightly different but pretty much equivalent patch: https://github.com/NixOS/nixpkgs/compare/master...lopsided98:nixpkgs:uboot-2024.01

I tested booting my version on my RockPro64, Rock64v2, ODROID-C2 and RPi 2B. The RPi 2B had some issues with auto-boot getting interrupted, but I'm not sure if U-Boot is to blame. No sign that the ODROID-XU4 is fixed, so I didn't test it.
