From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add multiple GPIO related packages by @joan2937
Date: Wed, 28 May 2025 15:03:48 +0000
Message-ID: <352308.c2916683828@nixpkgs.nixlore.dev>
In-Reply-To: <352308@nixpkgs.nixlore.dev>
References: <352308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352308#issuecomment-2916683828
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The bindings compile and run

What do you mean by "the bindings [..] run"?

> I haven't got past the `/nix/store/2gpij2mn31z0hnfy0803m9w34jzyjbhk-python3-3.12.10-env/lib/python3.12/site-packages/gpiozero/devices.py:300: PinFactoryFallback: Falling back from lgpio: 'can not open gpiochip'` error.

How exactly are you trying to use `gpiozero` with `lgpio`?
