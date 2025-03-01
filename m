From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: Fix packaging issues
Date: Sat, 01 Mar 2025 08:54:39 +0000
Message-ID: <385790.r2652354754@nixpkgs.nixlore.dev>
In-Reply-To: <385790@nixpkgs.nixlore.dev>
References: <385790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385790#pullrequestreview-2652354754
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this improvement, @YellowOnion !

*   The commit 5d98282d1b4add9137845e2e433f9e6cc880e0b0 ("Apply Sandro's suggestions.") should be squashed into the original commit (see also https://github.com/NixOS/nixpkgs/blob/6313551cd05425cd5b3e63fe47dbc324eabb15e4/CONTRIBUTING.md#commit-conventions ).  This helps if one is looking for a specific change in the history later (e.g. for bisection).
*   When you're doing this, you can fix the wording of point "1."

I tested this after rebasing onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/6313551cd05425cd5b3e63fe47dbc324eabb15e4): graphics, sound effects and background music work as well as volume control.  So besides the changes suggested here, I recommend merging this!
