From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zeromq: enable curve support
Date: Sat, 14 Sep 2024 12:30:48 +0000
Message-ID: <338064.c2350974659@nixpkgs.nixlore.dev>
In-Reply-To: <338064@nixpkgs.nixlore.dev>
References: <338064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338064#issuecomment-2350974659
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, but even so, transient unrelated breakage is an expected thing on staging, and that doesn't make it any less valid to add `pyzmq` as a passthru test. And I had high confidence any breakage _was_ unrelated as I had tested a cherry-picked version of this branch. I don't see any issue in what's happened here.
