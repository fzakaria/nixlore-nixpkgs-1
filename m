From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrfs mount failure on nixos 25.05 & 25.05 live cd
Date: Sun, 25 May 2025 11:26:18 +0000
Message-ID: <408631.c2907768274@nixpkgs.nixlore.dev>
In-Reply-To: <408631@nixpkgs.nixlore.dev>
References: <408631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408631#issuecomment-2907768274
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


It is probably a bug of udev device scan. I can mount the filesystem with mount -o device=/dev/sdd,device=/dev/sdc,device=/dev/sde /dev/sdc mnt
