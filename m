From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grub: failed to get blkid info
Date: Sat, 10 May 2025 06:26:36 +0000
Message-ID: <404907.c2868495619@nixpkgs.nixlore.dev>
In-Reply-To: <404907@nixpkgs.nixlore.dev>
References: <404907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404907#issuecomment-2868495619
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrmm.. maybe try gdisk on /dev/vda to make sure the partition table isn't messed up?
