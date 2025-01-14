From: "ckgxrg-salt" <ckgxrg-salt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF on Xen cannot boot
Date: Tue, 14 Jan 2025 14:20:51 +0000
Message-ID: <373469.c2590048808@nixpkgs.nixlore.dev>
In-Reply-To: <373469@nixpkgs.nixlore.dev>
References: <373469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373469#issuecomment-2590048808
X-GitHub-Login: ckgxrg-salt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried `serial = 'pty'` and `xl create -c ...cfg`
There's something interesting

For a short while I saw GRUB's tui, which means it indeed boots the installation iso

`Firmware Setup` just crashes the guest, and running the normal `NixOS Installer...` gives this before dying
`EFI stub: Loaded initrd from LINUX_EFI_INITRD_MEDIA_GUID device path`

#### Update
I tested an Arch installation iso, and systemd-boot's tui shows as expected
Booting Arch still crashes the guest

`EFI Shell` can load so guess we have a new tool now?

Well, I don't really know how to do with the efi shell now
