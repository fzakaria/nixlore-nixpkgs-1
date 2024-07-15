From: "Mastermindaxe" <Mastermindaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `enableFakechroot` doesn't work on darwin
Date: Mon, 15 Jul 2024 09:54:45 +0000
Message-ID: <327311.c2228115855@nixpkgs.nixlore.dev>
In-Reply-To: <327311@nixpkgs.nixlore.dev>
References: <327311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327311#issuecomment-2228115855
X-GitHub-Login: Mastermindaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I mean there are Docker images that are specifically built for `aarch64-darwin` on the docker hub as the underlying architecture.
> 
> I’m curious as to what images you’re looking at, but I suspect they might relate to the [Tart](https://tart.run) VM solution, which happens to use OCI container images.

I'm confused now 😅 I just tried looking it up, but I had to be referring to `linux/arm` https://docs.docker.com/build/building/multi-platform/ as the docker architecture. I can't find any darwin specific stuff now. Maybe I just mangled those in my head or can't find the documentation referring to that 🤦
