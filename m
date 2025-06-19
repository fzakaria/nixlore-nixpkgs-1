From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove maintainers with deleted GitHub accounts
Date: Thu, 19 Jun 2025 02:20:10 +0000
Message-ID: <418024.c2986370212@nixpkgs.nixlore.dev>
In-Reply-To: <418024@nixpkgs.nixlore.dev>
References: <418024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418024#issuecomment-2986370212
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we send them emails first? Although I think @NixOS/org should handle the job

Hmm. No strong feelings either way, but I think I'd lean against it for these accounts, which have been deleted and not replaced. (I'd treat that as a sign they would no longer like all statuses associated with the account.)

For the account that has been deleted but have a new account with the same username, I think reaching out privately would be prudent (and needed to confirm ownership of the new account). And for the multiple accounts who have changed their GitHub username, it'd be nice to have the renamed users specify if they want to change the attrname too. (And ideally make them make the PR themselves :) ) But none of those are in this PR.
