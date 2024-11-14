From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module system: "jig"
Date: Thu, 14 Nov 2024 12:27:01 +0000
Message-ID: <355648.c2476229047@nixpkgs.nixlore.dev>
In-Reply-To: <355648@nixpkgs.nixlore.dev>
References: <355648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355648#issuecomment-2476229047
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how to design one that is good enough but also allows us to easily migrate from the current state

Absolutely.

I think you're responding to:

> > This function is effectively an alternate (simpler?) `evalModules` that functions as a proxy instead of computing its own fixpoint.

Not the best phrasing of mine. It won't be a `types` type or an actual alternative _to_ `evalModules`; just an implementation of something that has a resemblance to `evalModules`. The goal is for it to produce modules that are compatible with `evalModules`.
