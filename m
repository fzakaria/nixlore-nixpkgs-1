From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Sun, 26 Jan 2025 20:45:17 +0000
Message-ID: <374944.c2614584617@nixpkgs.nixlore.dev>
In-Reply-To: <374944@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#issuecomment-2614584617
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## README for Reviewers

1. Approval: The package [was approved](https://github.com/NixOS/nixpkgs/pull/374944#pullrequestreview-2561202774) by a Darwin maintainer
2. One change: [simplifying the conditional package calls into a single line](https://github.com/NixOS/nixpkgs/pull/374944#discussion_r1929588828)
3. Comment: an idea for [potentially speeding up the update script](https://github.com/NixOS/nixpkgs/pull/374944#issuecomment-2612901124); requires research, tracking bug in #376791 
4. Comment: @pmarreck asked if the linux build would extend to WSL. Unfortunately, unless WSL identifies itself as {x86_64/aarch64}-Linux, it won't.
5. Rebased atop master
4. Bumped version to latest (0.45.4), [including Linux](https://github.com/NixOS/nixpkgs/commit/93677f019fff2390b17bb4ae849eb4175b12c142)
