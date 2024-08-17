From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] indi-full: Indi 3rdparty refactor
Date: Sat, 17 Aug 2024 23:20:40 +0000
Message-ID: <306650.c2295023853@nixpkgs.nixlore.dev>
In-Reply-To: <306650@nixpkgs.nixlore.dev>
References: <306650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306650#issuecomment-2295023853
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reviews! 
> Two (hopefully) minor things left:
>     * There is a merge conflict to be resolved

This is solved now, moved the changelog entry to a random position so hopefully it won't have a conflict anytime soon.

> 
>     * It fails on aarch64-linux as it tries to compile with Raspberry Pi GPIO support. Ofborg has the error log here https://logs.ofborg.org/?key=nixos/nixpkgs.306650&attempt_id=c546a1ea-0537-4f2e-b08c-f8d3dd622a59 and it looks like `pigpiod_if2.h` is missing. I'm not sure whether this is because the builder is not a RPi or if there is actually a dependency not declared?

I disabled the driver, this apparently relies on the pigpio library/service which is not avalable in nixpkgs currently.
 
> I think we should merge this, after these two are resolved :)

That would be great!
