From: "mcdonc" <mcdonc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add multiple GPIO related packages by @joan2937
Date: Wed, 28 May 2025 14:50:59 +0000
Message-ID: <352308.c2916638191@nixpkgs.nixlore.dev>
In-Reply-To: <352308@nixpkgs.nixlore.dev>
References: <352308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352308#issuecomment-2916638191
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For the record, I can confirm that both lgpio and the Python 3.12 bindings for it compile and run,
> 
> Wait, when you wrote this line ^, on which RPI board did you test it?

The 4B is the only one I've tried it on.  Sorry, "compile and run" might have been misleading.  The bindings compile and run, but I haven't got past the `/nix/store/2gpij2mn31z0hnfy0803m9w34jzyjbhk-python3-3.12.10-env/lib/python3.12/site-packages/gpiozero/devices.py:300: PinFactoryFallback: Falling back from lgpio: 'can not open gpiochip'` error.  I am currently trying to figure out how to turn on debug logging in lgpio to figure out *which* GPIO chip it can't find.
