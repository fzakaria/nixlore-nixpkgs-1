From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/buffybox: 3.2.0-unstable-2025-03-16 -> 3.3.0
Date: Thu, 08 May 2025 11:53:57 +0000
Message-ID: <403179.c2862771379@nixpkgs.nixlore.dev>
In-Reply-To: <403179@nixpkgs.nixlore.dev>
References: <403179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403179#issuecomment-2862771379
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i'd like to get back to tracking the official releases, i.e. the 3.3.0 tag. can we do that and then just `fetchpatch2 { ... }` whatever specific commits you need for it to be workable?

3.3.0 is completely fine to use (from my testing). Yes, the commits after that can be considered to be minor changes, but they're nice to have (the end user **might** not notice them but we would both agree that it would be nice if we'd avoid [this annoying bug](https://gitlab.postmarketos.org/postmarketOS/buffybox/-/commit/d8214b522a3cc72cd4639a1dd114103a02e9218c) [and undefined behavior](https://gitlab.postmarketos.org/postmarketOS/buffybox/-/commit/4e13c312241420cbb3e5cc7d4f0dd3e5d17449be))

It's up to you where we cut the cake
