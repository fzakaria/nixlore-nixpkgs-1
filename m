From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: diagram explaining what it means for a dependency to be propagated
Date: Tue, 05 Dec 2023 21:16:31 +0000
Message-ID: <271797.rc1416287442@nixpkgs.nixlore.dev>
In-Reply-To: <271797.rc1414563989@nixpkgs.nixlore.dev>
References: <271797@nixpkgs.nixlore.dev> <271797.rc1414563989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271797#discussion_r1416287442
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/propagation.svg b/doc/stdenv/propagation.svg

I'm not sure I have any examples from memory, except the static package set making a lot more things propagated. I kept propagation working with the cross stuff because it already existed, not because I thought it was a great concept. 

I don't think I really like propagated deps because it is a "solution" with unclear effects (run env hooks downstream more....huh? what's that?) in response to various domain-specific situations that should probably each be written down explicitly rather than translated into this awkward nixpkgs jargon. (For example, see `pkg-config`'s public vs private library dependencies. They explain it poorly but there is an actual domain-level concept there).
