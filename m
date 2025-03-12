From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_compat: use SDL3 through sdl2-compat
Date: Wed, 12 Mar 2025 16:27:00 +0000
Message-ID: <386495.c2718450872@nixpkgs.nixlore.dev>
In-Reply-To: <386495@nixpkgs.nixlore.dev>
References: <386495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386495#issuecomment-2718450872
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am also a little concerned about the seemingly flaky tests reported in [#386759 (comment)](https://github.com/NixOS/nixpkgs/pull/386759#issuecomment-2707779101). If this becomes a channel blocker over at hydra, things will be ugly.
> 
> Good point. There is an [environment variable](https://github.com/libsdl-org/sdl2-compat/blob/9544651fb39deefb2dd1aed9113af3b60898a1bb/test/testtimer.c#L124) that skips timer tests. Perhaps we should set it preemptively.

if this is as easy as an `export` in `preCheck` then i am in favor of that change. And that can be a separate commit with its own explanation too, will make the `git blame` more helpful.
