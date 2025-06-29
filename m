From: "David-Kopczynski" <David-Kopczynski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wyoming-openwakeword terminated by signal SIGILL (Illegal instruction)
Date: Sun, 29 Jun 2025 00:19:27 +0000
Message-ID: <358973.c3016179629@nixpkgs.nixlore.dev>
In-Reply-To: <358973@nixpkgs.nixlore.dev>
References: <358973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358973#issuecomment-3016179629
X-GitHub-Login: David-Kopczynski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@David-Kopczynski](https://github.com/David-Kopczynski) The N100 does support AVX2, so I'm not sure what syscall runs into SIGILL for you. Can you check dmesg?

I finally had time to check and it seems like the N100 is indeed working fine! The problem was with my VM on my Proxmox-Setup, where the CPU type is set to x86-64-v2 by default which does not support AVX2. Not sure why I never had any other problems, but I guess the performance is now also increased. Sorry for the false alert
