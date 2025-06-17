From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflow/labels: fix approved-by-maintainer label
Date: Tue, 17 Jun 2025 08:07:28 +0000
Message-ID: <417463.c2979359512@nixpkgs.nixlore.dev>
In-Reply-To: <417463@nixpkgs.nixlore.dev>
References: <417463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417463#issuecomment-2979359512
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wegank you can disable your bot's approval labeling now, if you haven't done so already. After this PR, we will have fixed all the known bugs and run every 10 minutes. Because we still have a slightly different interpretation of "approved by package maintainer" (not counting codeowners), the two bots would be flipping labels back and forth all the time.

Done on my end. I've also disabled the labelling of PRs managed by the workflows in https://github.com/nix-community/label-approved/pull/44.

> btw, which other labels is your bot managing? I know of the merge conflict label, but any others?

Would you like to handle the `2.status: stale` labels as follows?
https://github.com/NixOS/nixpkgs/blob/76ff11eece2b295dd4cecfe1d009bfa90a2ab4fb/.github/stale.yml#L2
