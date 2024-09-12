From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UKI direct boot
Date: Thu, 12 Sep 2024 10:50:09 +0000
Message-ID: <341357.c2345961705@nixpkgs.nixlore.dev>
In-Reply-To: <341357@nixpkgs.nixlore.dev>
References: <341357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341357#issuecomment-2345961705
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in case of `boot.loader.efi.canTouchEfiVariables = false;` current generation could be instead put as `/EFI/BOOT/BOOTX64.efi` and older ones could be accessible using boot from file functionality in firmware

How to choose other configurations? :thinking: 
The point is to have all the generations in UEFI boot menu and conveniently siwtch between them.
