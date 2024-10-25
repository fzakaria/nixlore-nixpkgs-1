From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: Fixups
Date: Fri, 25 Oct 2024 17:35:37 +0000
Message-ID: <350820.c2438418369@nixpkgs.nixlore.dev>
In-Reply-To: <350820@nixpkgs.nixlore.dev>
References: <350820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350820#issuecomment-2438418369
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(putting upstream's response to some questions here)

> > would it be possible to get regular aarch64-linux supported with the ocgcore distribution method?
> 
> Atm it's only being built by the ci but not distributed because we don't provide aarch64 linux builds, since they're very low in demand I'll have to think about it, ~~mostly how to name it in case~~
> 
> > The hardcoded libocgcore.so is x86_64 so that obv doesn't work. patching it to try libocgcorev8.so also fails, I assume because it's targeting android and thus not compatible enough?
> 
> It boils down to different libc _I once tried running a musl libc core on android, but that actually didn't work, I might have to retry it, who knows maybe they can all be merged into one, in which case the distribution problem would be solved as well
> 
> > my laptop is aarch64, I'd like to play against the AI and do the puzzles on it.
> 
> Unfortunately for now your only choice is to build things manually

I don't think starting a wild goose chase to catch up with the distributed card scripts' required ocgcore version any time a new one is needed makes sense. Let's just use the distributed solibs. Sucks for me, but oh well.
