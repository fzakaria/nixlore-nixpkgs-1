From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 16.10.6 -> 16.11.4
Date: Thu, 13 Jun 2024 09:49:25 +0000
Message-ID: <319486.c2165162921@nixpkgs.nixlore.dev>
In-Reply-To: <319486@nixpkgs.nixlore.dev>
References: <319486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319486#issuecomment-2165162921
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused about this test
@ofBorg build nixosTests.gitlab

As what I see is failure since the last staging-next (PR #316075), with lots of "Early termination of worker" and the test timing out (locally and [on Hydra](https://hydra.nixos.org/build/263071477)).  This PR doesn't help that issue, according to my testing, but the CI here looked like success :-/  This test failure blocks `nixos-unstable` now, BTW.
