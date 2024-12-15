From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] 6.4.22 --> 6.4.25
Date: Sun, 15 Dec 2024 13:37:31 +0000
Message-ID: <365270.c2543877599@nixpkgs.nixlore.dev>
In-Reply-To: <365270@nixpkgs.nixlore.dev>
References: <365270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365270#issuecomment-2543877599
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try the following:

1. Abort the current rebase operation (`git rebase --abort`). This should take you back to the state before you started your rebasee
2. Rebase only your changes onto master. In your case you only have a single commit that you want to rebase onto master. To do so, you can run `git rebase --onto origin/master HEAD~1` to rebase the latest commit

I think you might run into a conflict on master is already slightly ahead of your current branch.
