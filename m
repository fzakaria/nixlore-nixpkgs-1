From: "hwspeedy" <hwspeedy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: hardinfo 0.x -> 2.x (new upstream)
Date: Fri, 23 Aug 2024 18:06:26 +0000
Message-ID: <323355.c2307569560@nixpkgs.nixlore.dev>
In-Reply-To: <323355@nixpkgs.nixlore.dev>
References: <323355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323355#issuecomment-2307569560
X-GitHub-Login: hwspeedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure about that - They use potential harmfull functions in kernel to gain the io/mem ranges that needs uid=0 - so it's probably more a question of not putting too much code into the kernel or lack of time to make a read only version - interrupts, dma are readonly. Device trees shows io/mem ranges readonly.

The SPD modules are going towards autoloading and uses auto probe for now. The old eeprom is not loaded as that is deprecated way.

The DMI tables are to read number of dimm memory modules, no secret in DMI as far as I can see.

Let me know what you find out, thanx.
