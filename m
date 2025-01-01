From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antora-ui-default: update hash
Date: Wed, 01 Jan 2025 21:24:24 +0000
Message-ID: <369703.c2567150898@nixpkgs.nixlore.dev>
In-Reply-To: <369703@nixpkgs.nixlore.dev>
References: <369703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369703#issuecomment-2567150898
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thanks for following up on this! I should also have caught it

No worries.

> i now see that the attribute order in the fetcher may played a part in tripping me up. Could you order the attributes: `owner, repo, rev, hash`?

Done in commit 5ab7ac688634 ("antora-ui-default: conventionally sort fetch attributes"). I also did the same to the other related package in commit 031e8ea9ef4c ("antora-lunr-extension: conventionally sort fetch attributes").
