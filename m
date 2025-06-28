From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-merge-bot needs to market itself somehow
Date: Sat, 28 Jun 2025 10:35:05 +0000
Message-ID: <378214.c3015171111@nixpkgs.nixlore.dev>
In-Reply-To: <378214@nixpkgs.nixlore.dev>
References: <378214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378214#issuecomment-3015171111
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The merge bot is IMO wildly succesfull, having already climbed to number 30 on [nixpkgs/graphs/contributors](https://github.com/NixOS/nixpkgs/graphs/contributors):

![Image](https://github.com/user-attachments/assets/5b19d1a8-0bdf-4b66-b8a5-1954ff9ff0a5)

I also assume you don't go looking for merged r-ryantm PRs that often, so the two cases you're talking about are subject to selection bias.

r-ryantm does not run any of the merge-bot checks to see if the patch could satisfy the merge requirements, so instead it just always includes the notice and burdens the reviewer check if the requirements apply. This effectively makes the notice visual noise for maintainers who mainly maintain packages outside of by-name (for example python packages). What i propose is for the notice to be added to the OP _only when all conditions apply_.

But yes, this would burn a lot of CI minutes on performing a check that may apply to 5% of PRs. It may not be worth it.
