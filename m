From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] video2x: init at 6.4.0
Date: Thu, 27 Feb 2025 16:51:50 +0000
Message-ID: <384665.r2648454365@nixpkgs.nixlore.dev>
In-Reply-To: <384665@nixpkgs.nixlore.dev>
References: <384665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384665#pullrequestreview-2648454365
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey @alper-han , please double check the [CONTRIBUTING](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) guide to have a better idea of what is expected from a PR.

Here's a few key points I believe are missing:
- PR title (nitpick): prefer "init at" rather than "init"
- PR description: still mentions an app image
- You need to add yourself as a maintainer (one commit) and in a second commit push the package (with yourself added as a maintainer) - please see [existing merged PRs ](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aclosed+%22init+at%22+label%3A%2212.+first-time+contribution%22+)in the repo to understand the process / commit naming also.
- You might want to remove / amend `lib.platforms.unix` - I don't see any change from the snippet I've sent and I'm sure this still won't compile on Darwin.
