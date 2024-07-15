From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] birdtray: fix PATH handling, move to by-name
Date: Mon, 15 Jul 2024 14:22:52 +0000
Message-ID: <327363.c2228628684@nixpkgs.nixlore.dev>
In-Reply-To: <327363@nixpkgs.nixlore.dev>
References: <327363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327363#issuecomment-2228628684
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I get it. Re: pname use, I just don't like re-explaining / re-justifying the same arguments in multiple PRs to everyone who might disagree, and I'd rather have all the discussion about pname use in one place.

As for reformatting, I don't have a strong opinion either way, but folks such as `@SuperSandro2000` apparently do. In any case I consider it busy work to have to keep adding entries to the `.git-blame-ignore-revs`, and have to keep updating it if I rebase the commits, etc. Unless we are reformatting an entire package set or something the effort doesn't seem worth it to me. It's also not _enforced_ outside of certain paths that are already tracked in the CI (which would result in a CI fail).

I moved to `by-name` since that's not really automatable and (save for one person) I've basically never seen an objection to it. It also makes future changes easier.
