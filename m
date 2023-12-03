From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qmk on aarch64-darwin.
Date: Sun, 03 Dec 2023 13:24:54 +0000
Message-ID: <270986.c1837480090@nixpkgs.nixlore.dev>
In-Reply-To: <270986@nixpkgs.nixlore.dev>
References: <270986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270986#issuecomment-1837480090
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding AVR, it would be awesome if we had a test that ran some kind of AVR binary in an emulator, just as a smoke check. We're never going to have AVR builders (not sure that's even possible), but at least this way we'd notice when things break.
> 
> For STM32 we could get this sort of coverage from the `gnuk` package's test suite, which runs an emulator. I've been meaning to implement that.

qmk has `qmk mass-compile` which I believe is to CI test that all keyboard firmware at least builds. I think that could be a good test I can implement.
