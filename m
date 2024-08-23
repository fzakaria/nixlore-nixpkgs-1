From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernels after 6_9 have a performance regression in AMD gpu in some apps
Date: Fri, 23 Aug 2024 15:20:23 +0000
Message-ID: <336713.c2307307661@nixpkgs.nixlore.dev>
In-Reply-To: <336713@nixpkgs.nixlore.dev>
References: <336713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336713#issuecomment-2307307661
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is another workaround mentioned:

> (Also, unrelated, but I see that you have above 4G/64-bit decoding and resizable BAR disabled (due to only 256M of CPU-visible VRAM), you could also try enabling that (just above 4G is enough); some games take advantage of it.)

> turns out I had CSM enabled which stops resizeable bar from working. TIL.

You can check if it is enabled via `sudo dmesg | grep BAR=` as per https://wiki.archlinux.org/title/Improving_performance#Enabling_PCI_resizable_BAR
