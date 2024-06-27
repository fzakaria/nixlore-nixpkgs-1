From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.listparser: init at 0.20
Date: Thu, 27 Jun 2024 00:14:45 +0000
Message-ID: <322192.c2192825126@nixpkgs.nixlore.dev>
In-Reply-To: <322192@nixpkgs.nixlore.dev>
References: <322192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322192#issuecomment-2192825126
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium thanks for taking the time to weigh in: that did clear up the direction of python packaging in nixpkgs for me.

i understand the limitations with `propagatedBuildInputs`. i don't quite understand the need for `build-system` yet, after reading the discussions i could reach from https://github.com/NixOS/nixpkgs/pull/271597#issue-2021868316. but that's OK: it's clear enough that the direction of these things is settled. OTOH the idioms i use when packaging for myself v.s. packaging python libraries for nixpkgs are different enough now (and will grow more different in the future) that trying to do both doesn't make a whole lot of sense.

unless something pops up that i really, really want to share, i'm going to keep it simple and just package these smaller libraries locally (where they're still public, at least, just without the accessibility/reach of nixpkgs).
