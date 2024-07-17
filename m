From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnumake: do not use MAKE_CXX
Date: Wed, 17 Jul 2024 01:52:34 +0000
Message-ID: <314716.r2181657216@nixpkgs.nixlore.dev>
In-Reply-To: <314716@nixpkgs.nixlore.dev>
References: <314716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314716#pullrequestreview-2181657216
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I have some extra doubts about this specific project.

From a puristic perspective, it should be bootstrapped.
However, how can it be bootstrapped, given that a truckload of things that compose stdenv depend on it?

But let's postpone this. For now we need to test.
