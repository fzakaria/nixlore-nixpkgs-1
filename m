From: "rwxg" <rwxg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iterm2: 3.5.4 -> 3.5.10
Date: Sat, 23 Nov 2024 19:42:34 +0000
Message-ID: <357721.c2495633617@nixpkgs.nixlore.dev>
In-Reply-To: <357721@nixpkgs.nixlore.dev>
References: <357721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357721#issuecomment-2495633617
X-GitHub-Login: rwxg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please change the target branch of the PR to `master`. You are currently targeting a release-branch.

I based my change off of the `24.11-darwin` release branch, changing the target to `master` added all commits in the darwin-branch to this PR as you see. This doesn't seem right, please advise - should I have done something different since this is a darwin-specific package?
