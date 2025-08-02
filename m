From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Allow xwininfo to fail intermittently
Date: Sat, 02 Aug 2025 21:11:56 +0000
Message-ID: <402032.c3146726421@nixpkgs.nixlore.dev>
In-Reply-To: <402032@nixpkgs.nixlore.dev>
References: <402032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402032#issuecomment-3146726421
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will pull into #398413 and check if it fixes flakiness there.

FWIW, I didn't see the error again in that PR after applying the commit there, but this being a flakiness issue that I seemingly can't reproduce on any of my hardware makes it hard to properly judge if the issue is truly "fixed"…

We did run into this exact flakiness issue once while working on a VM test in NGIpkgs. I can't remember if it was a CI machine or on someone's hardware though, so again hard to check if this truly fixes the issue…. But this workaround *seems* still relevant sometimes, so I'll undraft this.
