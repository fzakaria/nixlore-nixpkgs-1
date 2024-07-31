From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-rpi: 6.6 kernel causes boot loop on Raspberry Pi 4
Date: Wed, 31 Jul 2024 09:49:03 +0000
Message-ID: <325473.c2260114931@nixpkgs.nixlore.dev>
In-Reply-To: <325473@nixpkgs.nixlore.dev>
References: <325473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325473#issuecomment-2260114931
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Managed to find another UART usb that doesn't cause corruption. Is there a way to make it more verbose?

Maybe try adding `loglevel=8` to kernel command line. This should enable highest verbose level in the kernel. It can go even more verbose per-component, but let's start from here.
