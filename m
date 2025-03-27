From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] SDL2: point alias to sdl2-compat
Date: Thu, 27 Mar 2025 07:53:02 +0000
Message-ID: <393386.c2757049078@nixpkgs.nixlore.dev>
In-Reply-To: <393386@nixpkgs.nixlore.dev>
References: <393386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393386#issuecomment-2757049078
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we look into fixing the remaining few packages using SDL2_classic to not do that?

i had intended to do that in a follow-up. As marcin-serwin pointed out, sdl2-compat is not yet always a fully adequate replacement for SDL2_classic. This means we likely will have to pin some packages back to SDL2_classic anyways, even if maybe not these particular ones.

I can have a poke and fix them if they are trivial enough, but i don 't think this is immediately *necessary* to do.
