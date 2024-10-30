From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging-next] xar: cannot build on x86_64-linux
Date: Wed, 30 Oct 2024 20:38:01 +0000
Message-ID: <352453.c2448327559@nixpkgs.nixlore.dev>
In-Reply-To: <352453@nixpkgs.nixlore.dev>
References: <352453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352453#issuecomment-2448327559
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It’d be good to coordinate that work in the Matrix macOS room. Linux‐to‐Darwin cross has been discussed before, but there are a bunch of issues we need to avoid. For instance, `cctools-port` is frequently behind, so we would likely want to extend our current `cctools`/`ld64` portability patches instead.
> 
> I believe our SDK derivation should basically just work as long as the relevant tools do. `stdenv` will need work (AIUI).

Glad to hear! I was a little concerned with directly messing with Nixpkgs things since I expected I'd bump into a lot of hiccups, particularly since this task isn't exactly "supported". Nonetheless, I'll start with trying to slowly piece together the smaller bits through the available derivations and see where I can go from there.
