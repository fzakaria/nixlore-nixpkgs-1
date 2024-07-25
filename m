From: "BonewheelMaster" <BonewheelMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: allow selecting qt5 or 6 and gtk3 or 4
Date: Thu, 25 Jul 2024 01:32:07 +0000
Message-ID: <292148.c2249190839@nixpkgs.nixlore.dev>
In-Reply-To: <292148@nixpkgs.nixlore.dev>
References: <292148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292148#issuecomment-2249190839
X-GitHub-Login: BonewheelMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get Vivaldi running on Plasma 6 by installing the package `libsForQt5.qt5.qtwayland` and using the Wayland Ozone backend (achieved by adding `--ozone-platform=wayland`).
