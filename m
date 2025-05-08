From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grub: failed to get blkid info
Date: Thu, 08 May 2025 07:00:57 +0000
Message-ID: <404907.c2861994097@nixpkgs.nixlore.dev>
In-Reply-To: <404907@nixpkgs.nixlore.dev>
References: <404907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404907#issuecomment-2861994097
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try `dd if=/dev/zero of=zerofill bs=128k` (and then delete it to recover space). The ZFS nvlists in question are both toward the start and end of the partition, wiping them out should make disko work again.

I used this command to completely fill the partition, and remove it. But it didn't work.
