From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages/rpi-gpio2: incompatible with gpiod
Date: Sat, 04 Nov 2023 16:30:23 +0000
Message-ID: <263759.c1793489652@nixpkgs.nixlore.dev>
In-Reply-To: <263759@nixpkgs.nixlore.dev>
References: <263759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263759#issuecomment-1793489652
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have since updated the component I was using rpi-gpio2 with to use libgpiod directly (https://github.com/thecode/ha-rpi_gpio/pull/212).

Should we mark this component broken in nixpkgs, or perhaps just remove it entirely? It doesn't appear to be used anywhere within nixpkgs. /cc @onny
