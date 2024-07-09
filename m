From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-rpi: 6.6 kernel causes boot loop on Raspberry Pi 4
Date: Tue, 09 Jul 2024 05:47:53 +0000
Message-ID: <325473.c2216628885@nixpkgs.nixlore.dev>
In-Reply-To: <325473@nixpkgs.nixlore.dev>
References: <325473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325473#issuecomment-2216628885
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well... this is unfortunate.

I tested kernel upgrades by applying it first on my RPi 4 running NixOS 23.05. The kernel is built with NixOS 23.05 kernel config and toolchain, and it does run fine.

However, NixOS's default kernel config has changed since then, and then there's toolchain differences, so it's difficult to test without a spare RPi with NixOS unstable installed. Unfortunately I don't have one, and I can't upgrade my RPi 4 to NixOS unstable (its running a task in my home), so I won't be able to help.

Do you have a UART serial connector? It should be able to give you kernel debug info even if the DRM system is broken.
