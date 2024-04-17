From: "thedaringdev" <thedaringdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-dfr: init at 0.2.0
Date: Wed, 17 Apr 2024 03:02:57 +0000
Message-ID: <277549.c2060260512@nixpkgs.nixlore.dev>
In-Reply-To: <277549@nixpkgs.nixlore.dev>
References: <277549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277549#issuecomment-2060260512
X-GitHub-Login: thedaringdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for packaging!
> 
> How are you using this?
> 
> I get this:
> 
> ```
> $ sudo /tmp/tmp.Xx745C5nhu/result/bin/tiny-dfr
> thread 'main' panicked at src/main.rs:314:43:
> called `Result::unwrap()` on an `Err` value: No touchbar device found, attempted: [
>     /dev/dri/card2: Device or resource busy (os error 16),
>     /dev/dri/card1: Operation not supported (os error 95),
>     /dev/dri/card0: Device or resource busy (os error 16)
> ]
> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> ```
> 
> Others seem to be having trouble too: https://github.com/WhatAmISupposedToPutHere/tiny-dfr/issues

I just tried building the package on my `MacBook Pro (13-inch, M1, 2020)`  running `nixos-apple-silicon` and it works fine.
