From: "nesteroff" <nesteroff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromium: add the ability to set initial preferences
Date: Wed, 06 Mar 2024 19:51:23 +0000
Message-ID: <293251.c1981671853@nixpkgs.nixlore.dev>
In-Reply-To: <293251@nixpkgs.nixlore.dev>
References: <293251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293251#issuecomment-1981671853
X-GitHub-Login: nesteroff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-review` is happy :)
> 
> Just one more thing: You need to squash/rebase your last commit into your first commit. As per our [commit conventions](https://github.com/NixOS/nixpkgs/blob/58ae79ea707579c40102ddf62d84b902a987c58b/CONTRIBUTING.md#commit-conventions) we don't have "fix up" commits but rather just rebase and force push all the time.
> 
> I'll mark your PR as draft until that's done, so if the rebase goes sideways (happens from time to time), GitHub won't mass-ping all codeowners.
> 
> If you need help or have questions let me know.
> 
> PS: Do you want this change to be backported to `23.11` stable as well?
> 
> Result of `nixpkgs-review pr 293251` run on x86_64-linux [1](%5Bgithub.com/Mic92/nixpkgs-review%5D(https://github.com/Mic92/nixpkgs-review))
> 
> 2 packages marked as broken and skipped:
> 2 packages blacklisted:
> 1 package failed to build:
> 73 packages built:

Ah, ok, I amended the commit and rebased on top of master. Thanks for testing it!
I guess it would be nice to backport it to 23.11 if you think it meets the criteria.
