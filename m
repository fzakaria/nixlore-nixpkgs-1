From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qmk on aarch64-darwin.
Date: Sun, 03 Dec 2023 12:31:58 +0000
Message-ID: <270986.c1837466914@nixpkgs.nixlore.dev>
In-Reply-To: <270986@nixpkgs.nixlore.dev>
References: <270986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270986#issuecomment-1837466914
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> QMK broke on `x86_64-darwin`...
> 
> cc @amjoseph-nixpkgs

Ah, it's been nearly a decade since I was a Darwin user; I'm afraid I'm not too much help with that.  Fortunately @reckenrode is.

Regarding AVR, it would be awesome if we had a test that ran some kind of AVR binary in an emulator, just as a smoke check.  We're never going to have AVR builders (not sure that's even possible), but at least this way we'd notice when things break.

For STM32 we could get this sort of coverage from the `gnuk` package's test suite, which runs an emulator.  I've been meaning to implement that.
