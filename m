From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UKI direct boot
Date: Thu, 12 Sep 2024 10:45:22 +0000
Message-ID: <341357.c2345935466@nixpkgs.nixlore.dev>
In-Reply-To: <341357@nixpkgs.nixlore.dev>
References: <341357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341357#issuecomment-2345935466
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>boot entries directly in the UEFI boot menu

in case of `boot.loader.efi.canTouchEfiVariables = false;` current generation could be instead put as `/EFI/BOOT/BOOTX64.efi` and older ones could be accessible using boot from file functionality in firmware
