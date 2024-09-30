From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Towards unified image builders
Date: Mon, 30 Sep 2024 18:02:13 +0000
Message-ID: <324817.c2383844876@nixpkgs.nixlore.dev>
In-Reply-To: <324817@nixpkgs.nixlore.dev>
References: <324817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324817#issuecomment-2383844876
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting, I may need to experiment with this. But isn't the resulting image still GPT?

It's specific to grub I think.   You put (part of) GRUB in the MBR;   that code the loads the rest of the GRUB bootloader from the GRUB partition.  And then the grub bootloader reads the kernels and initrds from the ESP

https://en.wikipedia.org/wiki/BIOS_boot_partition
