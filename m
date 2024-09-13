From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] [staging] perl: 5.38.2 -> 5.40.0
Date: Fri, 13 Sep 2024 23:04:04 +0000
Message-ID: <333286.c2350664599@nixpkgs.nixlore.dev>
In-Reply-To: <333286@nixpkgs.nixlore.dev>
References: <333286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333286#issuecomment-2350664599
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the [commit message](https://github.com/NixOS/nixpkgs/commit/e630216c6b64c08dfdf975938b542b6f7a5795fd), I wrote this:

> After discussing on Matrix in the [#staging](https://matrix.to/#/#staging:nixos.org) room, I'm merging this as-is without waiting for changes to the `enableParallelBuilding = false;` line.
>
> There are several in-the-wings PRs ([notably one](https://github.com/NixOS/nix/pull/11143) from @emilazy) that attempt to bring load-limit, which is a more sensible accounting of the work that a derivation is doing, into Nix itself. If and when that lands, we'll be able to just set `enableParallelBuilding = true;` again, without any [specific casing](https://github.com/NixOS/nixpkgs/pull/328677) around the `NIX_BUILD_CORES` stdenv variable.

I'm realizing that this message is not surfaced in the PR _or_ that discoverable other than by hovering over the hash, so I'm committing to writing something on a PR if I do a merge commit message like that again.

<hr/>

More generally, I'd like be part of the **solution** to a problem many, many, many contributors to Nixpkgs say they have: they don't know where the "finish line" is for merging their PR, and which feedback is blocking and which is just a general discussion or dissatisfaction about the state of the world.

And so as a result as their limited capacity for discussion, or to keep up with the tax of keeping a PR fresh, many excellent contributions have died on the vine, despite _no one_ in the PR process actually deciding to **block** the PR for a specific reason.

That's not a worry here. Perl 5.40 is going to happen one way or another. So making this be the place to make a stand isn't the wisest decision I've ever made...

What I'd like to do is help us, the collective who keeps Nixpkgs humming, become better about crisply stating objections **by making an ask to contributors to do that** and, failing to hear objections that state that they block the PR, merging it.

I'm very open to feedback about how I do this, about the length of time for a debate or waiting for contributors to have their say. Definitely going to get this wrong some of the time.

I'm much less open to practices that end up contributing to a culture of endless debate without clear messages like "I oppose merging this PR because it does XYZ, and XYZ shouldn't be done." The request changes button is right there, it's useful to ask people to click it when needed, otherwise, let's merge and iterate.

Again, definitely might have gotten that wrong in this case. Based on @atemu's message above, it sounds like they didn't consider their feedback blocking, so I do feel like it's a fair move to merge, but I am open to feedback about how I ought to behave in the future.
