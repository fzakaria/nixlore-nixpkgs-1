From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feather: init at 2.5.2
Date: Wed, 08 Nov 2023 11:41:52 +0000
Message-ID: <265694.r1717360432@nixpkgs.nixlore.dev>
In-Reply-To: <265694@nixpkgs.nixlore.dev>
References: <265694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265694#pullrequestreview-1717360432
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 265694` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- feather

---

Some things I wouldn't say are worth blocking over, but perhaps still good to mention / talk about.

CMake says there are disabled tests which could be enabled, but [upstream says](https://github.com/feather-wallet/feather/blob/135f1987c9548372a111c276962ac1a67ddc00c7/MAINTENANCE.md)

> Feather does not currently have a test suite (apart from the tests in the Monero submodule), this is a WIP.

…so not sure if enabling them makes sense, or how much effort it would take to get them working.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
