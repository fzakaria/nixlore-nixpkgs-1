From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sun, 12 Jan 2025 18:49:46 +0000
Message-ID: <368739.c2585871939@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2585871939
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cant i just remove the `/nixt` folder now by `rm -rf /nixt`?

Should be so! I was planning for a no-external-boot no-force-poweroff transition, once you are OK doing things from a Ubuntu Live image, things get simpler.

On separate `/var/`: I have separate `/` `/nix` `/home` `/root` `/var` `/var/db` `/var/log` `/tmp` (and `/boot` on `vfat`)

`/var/db` has some pretty large PostgreSQL stuff. 

It separates the mess-ups with runaway filling one of the partitions.
