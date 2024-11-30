From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't deploy nixos config due to systemd-boot
Date: Sat, 30 Nov 2024 16:20:28 +0000
Message-ID: <331170.c2509022981@nixpkgs.nixlore.dev>
In-Reply-To: <331170@nixpkgs.nixlore.dev>
References: <331170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331170#issuecomment-2509022981
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for anyone hitting this on search, you will also hit this, if you have systemd-boot of another arch on ESP for me this issyue was resolved with

```
rm /boot/EFI/systemd/systemd-bootaa64.efi
rm /boot/EFI/BOOT/BOOTAA64.EFI
```
