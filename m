From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Wed, 11 Sep 2024 10:40:06 +0000
Message-ID: <341087.c2343281290@nixpkgs.nixlore.dev>
In-Reply-To: <341087@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#issuecomment-2343281290
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  that's what you think then I'll try to get a flag for --enable-all done

An overridable flag would be fine, as well.

> however I don't think any bootloader in nixpkgs does that.

Fair point! To be honest, when I added Limine to nixpkgs, I always had the "I'm an OS hacker and need a Multiboot2 bootloader that is cooler as GRUB" glasses on. For that, Limine is nice.

But Limine should also align with the other bootloaders in nixpkgs. I agree with you, we are on the same page.
Further, to have a `boot.loader.limine.enable` option eventually would be cool.


TL;DR:

As long as a working `--enable-all` flag (attribute to the derivation) or the `symlinkJoin` approach mentioned above will work reasonably, I'm fine with that. I just don't want to limit end users and provide them with flexibility for using Limine as bootloader in their custom OS projects.
