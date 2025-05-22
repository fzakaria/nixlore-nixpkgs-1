From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Thu, 22 May 2025 14:21:08 +0000
Message-ID: <327982.c2901415494@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2901415494
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope this could be relevant here and helpful in order to make this issue a bit more productive again:

My question is: who can we reach out to in order to make the final decision whether or not zen browser will be included in nixpkgs at all? Is it the SC? Is it a committer vote? Is it a contributor vote? I've seen a lot of discourse in this PR, but I think it boils down to (from what I've read, please correct me if I'm wrong):
- Zen browser is a nice firefox fork, which many (600+) people would like to see in nixpkgs
- Zen browser tends to be vulnerable and lagging behind upstream mozilla critical security patches
- It is still in beta
- It has just one maintainer
- Another browser fork is a big burden for Hydra
- It is trivial for a NixOS user to install as appimage/flatpak when the system is configured to do so
- As of now it isn't clear who can maintain this package AFAICT

To be fair, it seems like they've "recovered" from the problem, and [released a build based on FF 138.0.4](https://github.com/zen-browser/desktop/releases/tag/1.12.6b) just 3 days after the security advisory came in. If that can be kept up (without doing another vulnerable revert) the second point in the list here should count as "dealt with" IMHO.

So all in all, could we get some closure on this one? I don't want to push too hard on this, but I think most relevant points have been made.
