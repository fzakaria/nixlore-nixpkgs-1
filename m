From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.broadcom_sta: add fixes, patches for kernel 6.15, and security notices
Date: Sun, 20 Jul 2025 05:33:29 +0000
Message-ID: <421163.c3093219497@nixpkgs.nixlore.dev>
In-Reply-To: <421163@nixpkgs.nixlore.dev>
References: <421163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421163#issuecomment-3093219497
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also found that broadcom_sta is referenced in the manual [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/installation/building-nixos.chapter.md?plain=1#L52), which maybe should be updated to include `NIXPKGS_ALLOW_INSECURE` or changed to use a different module for the example.
