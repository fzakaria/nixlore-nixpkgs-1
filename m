From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Ollama in 24.05 Stable
Date: Thu, 06 Jun 2024 22:07:02 +0000
Message-ID: <316919.c2153480301@nixpkgs.nixlore.dev>
In-Reply-To: <316919@nixpkgs.nixlore.dev>
References: <316919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316919#issuecomment-2153480301
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roman3pm said:
> > 2. Maybe building the rocm version of ollama is so resource intensive (cpu and memory) that it's causing your computer to choke on it while it's building.
>
> Sorry for the slight off-topic question, but is there any chance of using a pre-built rocm binary from the nix cache? This might also help with build failures.

---

If you look lower in [my comment](https://github.com/NixOS/nixpkgs/issues/316919#issuecomment-2151360210), you'll find I do mention caching binaries.

> If [theory 2] is the case, then the only solution I can think of would be to cache the rocm (and cuda) binaries and dependencies. However, I don't currently know how to do this, so it would take some time while I find and ask people who know more than I do.

This is something I want to do, but I don't know how, or if it's even possible for arbitrary derivations. However, caching is looking more and more like the only real solution to me.
