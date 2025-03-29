From: "jasoncrevier" <jasoncrevier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heynote: init at 2.1.3
Date: Sat, 29 Mar 2025 16:33:01 +0000
Message-ID: <391457.c2763660458@nixpkgs.nixlore.dev>
In-Reply-To: <391457@nixpkgs.nixlore.dev>
References: <391457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391457#issuecomment-2763660458
X-GitHub-Login: jasoncrevier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Okay, well now I have no idea what kind of mess I've created...
> 
> Well, you achieved your primary goal in squashing your previous commits. But you accidentally touched two commits that were not supposed to be part of this PR (they now show up as the first two commits).
> 
> I suggest you rebase again with `git rebase -i master`. From the list you get there, you mark the first two commits (those which are not yours) with `d` for "drop". Then proceed. This should clean it up.

Thank you! I think I got it now.
