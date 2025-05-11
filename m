From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/archtika: remove module and package
Date: Sun, 11 May 2025 16:12:13 +0000
Message-ID: <406192.r2831439662@nixpkgs.nixlore.dev>
In-Reply-To: <406192@nixpkgs.nixlore.dev>
References: <406192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406192#pullrequestreview-2831439662
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As someone who reviewed your initial PR, this is quite disappointing to see, and puts us in a difficult position due to the timing.
We've entered the [25.05 release freeze](https://github.com/NixOS/nixpkgs/issues/390768) in April, which means that breaking changes, like module removals, cannot occur anymore.

This means that someone will need to maintain this for 25.05 for it to be correctly removed in 25.11 after the branch-off. That said, this may qualify for a freeze exception from the @NixOS/nixos-release-managers due to its alleged unpopularity.
