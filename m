From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove maintainers with deleted GitHub accounts
Date: Thu, 19 Jun 2025 02:24:17 +0000
Message-ID: <418024.c2986375724@nixpkgs.nixlore.dev>
In-Reply-To: <418024@nixpkgs.nixlore.dev>
References: <418024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418024#issuecomment-2986375724
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least the srghma account hasn't been deleted — it may have been suspended. There's a chance the account could be restored. Data can still potentially be retrieved from `https://api.github.com/users/[username]/starred`

I wasn't aware of that trick! Looks like only ga1aksy and srghma don't 404 there. I'll remove them from the PR.
