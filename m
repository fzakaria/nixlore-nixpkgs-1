From: "sgiath" <sgiath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rns: unvendor esptool
Date: Mon, 26 Aug 2024 10:06:52 +0000
Message-ID: <337346.c2309841116@nixpkgs.nixlore.dev>
In-Reply-To: <337346@nixpkgs.nixlore.dev>
References: <337346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337346#issuecomment-2309841116
X-GitHub-Login: sgiath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried it locally and this is the log I have got:

```
[10:05:41] Checking firmware file availability...
[10:05:41] Retrieving latest version info from https://unsigned.io/firmware/latest/?v=2.1.3&variant=rnode_firmware_lora32v21_tcxo.zip
[10:05:42] The selected firmware for this board is version 1.72
[10:05:42] Using existing firmware file: rnode_firmware_lora32v21_tcxo.zip for version 1.72
[10:05:42] Verifying firmware integrity...
[10:05:43] Decompressing firmware...
[10:05:43] Firmware decompressed
[10:05:43] Flashing RNode firmware to device on /dev/ttyACM0
[10:05:43] Error while flashing
[10:05:43] [Errno 2] No such file or directory: '/nix/store/hcyz3k527z9429b0i64f1nazbl72nrji-esptool-4.7.0/bin/esptool.py--chip'
```

You just probably need to add space after the path
