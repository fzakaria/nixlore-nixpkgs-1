From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 09:09:16 +0000
Message-ID: <419481.c2999473520@nixpkgs.nixlore.dev>
In-Reply-To: <419481@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#issuecomment-2999473520
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But this would cause the big list to change more frequently from run-to-run and thus make it more likely to miss some PRs when going from page-to-page in different runs. This problem still exists when older PRs are merged or closed, the whole list will shift a bit and thus some PRs will be lost in the current iteration.

I was going to hold off asking until I'd looked at the diff... But I was curious how you were handling pagination here. Especially given we're dealing with a moving target and between each run it is likely that more PRs were "updated", therefore shifting their position in search results and changing whether they match the search query.
