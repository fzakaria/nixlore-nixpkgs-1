From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UKI direct boot
Date: Sat, 21 Sep 2024 15:17:30 +0000
Message-ID: <341357.c2365223563@nixpkgs.nixlore.dev>
In-Reply-To: <341357@nixpkgs.nixlore.dev>
References: <341357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341357#issuecomment-2365223563
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seem to operate on systemd-boot's own EFI variables? The only generic EFI commands seem to be:

```
Generic EFI Firmware/Boot Loader Commands:
  status               Show status of installed boot loader and EFI variables
  reboot-to-firmware [BOOL]
                       Query or set reboot-to-firmware EFI flag
```
