From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gowall: 0.2.0 > 0.2.1
Date: Wed, 23 Apr 2025 18:16:43 +0000
Message-ID: <400919.c2825135146@nixpkgs.nixlore.dev>
In-Reply-To: <400919@nixpkgs.nixlore.dev>
References: <400919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400919#issuecomment-2825135146
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What is export $HOME= variable for
> 
> @FKouhai ftr, that's why the split in #398764 was strictly better: There was a commit message with an explanation for that change. Imho there are really 3 independent changes here, so the other PR was perfect. Ah, no it's **4** changes now, because you also added yourself as maintainer. That's certainly not related to the update.

yeah after seeing the PR that updates the CONTRIBUTING I can see it a bit clearer now, when I made the review, based on reviews I was given and trying to keep the number of commits minimal. also I could make the argument that it would've been better to make a comment on the update rather making a separate commit and use its message to point out the why's imho it's a trade off because atomic commits can also be really meaningful specially when a change has to be reverted
