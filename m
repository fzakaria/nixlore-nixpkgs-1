From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: fix fallout from #293302
Date: Wed, 17 Apr 2024 18:04:58 +0000
Message-ID: <304850.c2061907872@nixpkgs.nixlore.dev>
In-Reply-To: <304850@nixpkgs.nixlore.dev>
References: <304850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304850#issuecomment-2061907872
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything is fine now
```
Version 8179 -> 8180:
  initrd-linux: 6.8.6 → 6.8.7, +527.3 KiB
  initrd-nixos.conf: ε → ∅
  linux: 6.8.6, 6.8.6-modules → 6.8.7, 6.8.7-modules, +89.3 KiB
  nixos-system-nixos: 24.05.20240417.9884c91 → 24.05.20240417.5784e9d
```
