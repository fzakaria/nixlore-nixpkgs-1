From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irrlicht: 1.8.4 -> 1.8.5
Date: Sat, 03 Aug 2024 00:51:28 +0000
Message-ID: <321139.c2266307233@nixpkgs.nixlore.dev>
In-Reply-To: <321139@nixpkgs.nixlore.dev>
References: <321139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321139#issuecomment-2266307233
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I neither have darwin, and consider the slow darwin CI a major obstacle to nixpkgs. The fact that i have to leave PRs alone for several days before safely merging them simply infuriates me. This is why i am so quick to suggest marking darwin broken and leaving it for others to solve.

The final suggestion i came with is to properly stop darwin builds. `meta.broken` expects a boolean, not a list of system strings. `meta.badPlatforms` on the other hand accepts a list of system strings. Yours was thing in the middle, hence why i suggested both options.
