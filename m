From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: switch to NIXPKGS_CI specific variables
Date: Mon, 27 Jan 2025 12:22:39 +0000
Message-ID: <373935.c2615617472@nixpkgs.nixlore.dev>
In-Reply-To: <373935@nixpkgs.nixlore.dev>
References: <373935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373935#issuecomment-2615617472
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because I was confused for a sec: This PR doesn't need to be backported because:
- The backport action is only useful on master branches (you don't need to backport PRs that are already going to the release branch)
- The periodic actions are only triggered based on the master branch
