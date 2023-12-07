From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raspberrypi-eeprom: 2023.01.11-138c0 -> 2023.10.30-2712
Date: Thu, 07 Dec 2023 08:18:55 +0000
Message-ID: <262105.c1844870355@nixpkgs.nixlore.dev>
In-Reply-To: <262105@nixpkgs.nixlore.dev>
References: <262105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262105#issuecomment-1844870355
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but i don't think any automated updates will work properly

Automated updates should work properly as long as no new Raspberry Pi is released, which only happens every couple years. And even then, now that the `rpi-eeprom` tool and Nixpkgs package already support more than one Raspberry Pi, I expect the code to still work for the existing Pis if a new Pi is released. It just won't automatically work for that new Pi.
I think a little manual intervention per new Raspberry Pi is fine.
