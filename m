From: "truatpasteurdotfr" <truatpasteurdotfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MacBookPro12,1 hang on poweroff/reboot when zfs module is added
Date: Fri, 29 Mar 2024 20:49:16 +0000
Message-ID: <300080.c2027723079@nixpkgs.nixlore.dev>
In-Reply-To: <300080@nixpkgs.nixlore.dev>
References: <300080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300080#issuecomment-2027723079
X-GitHub-Login: truatpasteurdotfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possibly a side effect to the kernel version change due to adding zfs support.
I have an `BUG: kernel NULL pointer dereference, address: 0000000000000020` in dmesg for v19
compared to v18 in `dmesg`.
[dmesg.v18.txt](https://github.com/NixOS/nixpkgs/files/14808461/dmesg.v18.txt)
[dmesg.v19.txt](https://github.com/NixOS/nixpkgs/files/14808462/dmesg.v19.txt)
