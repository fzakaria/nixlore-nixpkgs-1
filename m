From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: add baseline release
Date: Sat, 24 Aug 2024 10:10:04 +0000
Message-ID: <313760.c2308305185@nixpkgs.nixlore.dev>
In-Reply-To: <313760@nixpkgs.nixlore.dev>
References: <313760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313760#issuecomment-2308305185
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hi. regarding [this commit](https://github.com/NixOS/nixpkgs/commit/c5435f8253de8a1cc347b653500a0faecdfde76c) - what decision would be more reasonable?
> 
> 1. use default version for `x86_64-darwin` system in `bun` package and baseline version in `bunBaseline` package (current state of this PR)
> 2. use baseline version in `bun` package and exclude `x86_64-darwin` system from `bunBaseline` package

I would say first one as support as a pr will most likely be made for this version some time in the future. 
but I would say for the baseline use `passthru` as to creating another package will be a lot of maintaining plus it makes it harder to browse in the Nixpkgs repo.
