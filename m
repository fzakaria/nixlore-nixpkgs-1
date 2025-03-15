From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_compat: use SDL3 through sdl2-compat
Date: Sat, 15 Mar 2025 09:15:45 +0000
Message-ID: <386495.c2726370085@nixpkgs.nixlore.dev>
In-Reply-To: <386495@nixpkgs.nixlore.dev>
References: <386495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386495#issuecomment-2726370085
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > drop from propagated here, then merge?
> 
> This will complicate #389106, are we okay with that?

https://github.com/NixOS/nixpkgs/pull/389106 is no longer a mass rebuild, which means debugging failing builds can now reasonably be done on master too. Given the relatively quick reaction time, i am happy to fix retroactively where necessary.
