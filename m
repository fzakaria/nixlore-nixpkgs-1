From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't deploy nixos config due to systemd-boot
Date: Fri, 02 Aug 2024 03:12:31 +0000
Message-ID: <331170.c2264430401@nixpkgs.nixlore.dev>
In-Reply-To: <331170@nixpkgs.nixlore.dev>
References: <331170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331170#issuecomment-2264430401
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[one mass rebuild later]

```
> Adding configuration to bootloader
updating systemd-boot from 256.2 to 256.4
Copied "/nix/store/jw5bsj7sihwx2hm3njhdlmdnmpy37chh-systemd-256.4/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/systemd/systemd-bootx64.efi".
Copied "/nix/store/jw5bsj7sihwx2hm3njhdlmdnmpy37chh-systemd-256.4/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/BOOT/BOOTX64.EFI".
```

good news, that fixed it, thank you!
