From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taglib: 1.13.1 -> 2.0.2
Date: Sat, 11 Jan 2025 18:13:38 +0000
Message-ID: <295648.c2585362650@nixpkgs.nixlore.dev>
In-Reply-To: <295648@nixpkgs.nixlore.dev>
References: <295648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295648#issuecomment-2585362650
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sdht0 Are you still (planning on) working on this - that is, splitting it into `taglib` & `taglib_1`? Otherwise I'd like to work on this.

Worth noting that both should also really set `meta.platforms` to *something*, i.e. `lib.platforms.unix`. I'm assuming that's why this package doesn't show up properly on [search.nixos.org](https://search.nixos.org).
