From: "netthier" <netthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] kluctl: 2.22.1 -> 2.25.0
Date: Thu, 18 Jul 2024 11:01:46 +0000
Message-ID: <328146.c2236223509@nixpkgs.nixlore.dev>
In-Reply-To: <328146@nixpkgs.nixlore.dev>
References: <328146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328146#issuecomment-2236223509
X-GitHub-Login: netthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how to make the CI cherry-pick check happy. My commit builds on https://github.com/NixOS/nixpkgs/commit/512e8afdb96591aacbe155974c92fb40d317d6af, which seems to be missing from this branch.
Do I leave the `stdenv` out or not?
