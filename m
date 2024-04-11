From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: Get Darwin icon working
Date: Thu, 11 Apr 2024 22:06:32 +0000
Message-ID: <302846.c2050637780@nixpkgs.nixlore.dev>
In-Reply-To: <302846@nixpkgs.nixlore.dev>
References: <302846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302846#issuecomment-2050637780
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we move more of the `postPatch` steps to within the darwin branch?

We could move all of it to the Darwin branch, and only test that the patching works when & where we need it. That'll require a Darwin system to test if the patching still applies after i.e. an update though, which is why we generally avoid doing that (anecdotally: OfBorg exists, but the Darwin builders don't always cooperate).

Is there a strong opposition to running this on all platforms, i.e. because you can't test that the result actually works correctly on Darwin and doesn't affect Linux? Then I'd be fine with moving it.
