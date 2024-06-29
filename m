From: "garret" <garret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd.enable breaks the boot.initrd.network.ssh.authorizedKeys
Date: Sat, 29 Jun 2024 14:05:32 +0000
Message-ID: <294032.c2198205748@nixpkgs.nixlore.dev>
In-Reply-To: <294032@nixpkgs.nixlore.dev>
References: <294032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294032#issuecomment-2198205748
X-GitHub-Login: garret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was planning today to follow the [wiki](https://nixos.wiki/wiki/Remote_disk_unlocking) to remote unlock my nixos server (with encrypted luks2 btrfs root partition) for the first time. However, I found this github issue where it seems it is claimed that the wiki is wrong. May I ask what should be the correct way? I am sorry but I am still quite a newbie with nixos/initrd/encryption.
