From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresql: 13.18 -> 13.20, 14.15 -> 14.17, 15.10 -> 15.12, 16.6 -> 16.8, 17.2 -> 17.4
Date: Tue, 18 Feb 2025 10:29:20 +0000
Message-ID: <382282.c2665216808@nixpkgs.nixlore.dev>
In-Reply-To: <382282@nixpkgs.nixlore.dev>
References: <382282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382282#issuecomment-2665216808
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed updates to the stamped new version by commit rev to this PR (I hope you don't mind pushing to your PR, @ma27).

We can either go ahead with this now, and then change back to the tag (with the same underlying commit) later this week, or we can wait until the tag appears.

I must admit I still don't understand the whole picture of "why and which rebuilds really matter for a merge to master", and I also don't really know what the implications of both would be in terms of "when will this update hit unstable". So I can't really make the best judgment of the practicality of each approach.

Edit: We should also think about the best course of action for backporting. Can we do this in one go to `release-24.11` or do we need to go through staging there as well?
