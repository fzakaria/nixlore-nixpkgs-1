From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/path: properly handle /. in hasStorePathPrefix
Date: Mon, 14 Jul 2025 09:30:28 +0000
Message-ID: <389497.c3068622684@nixpkgs.nixlore.dev>
In-Reply-To: <389497@nixpkgs.nixlore.dev>
References: <389497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389497#issuecomment-3068622684
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't [this line](https://github.com/NixOS/nixpkgs/pull/387304/files#diff-fe88ea774079337ab124dccf0b4b29d0078ebf50daf0b5f613e1f6546d05e4d4R168) cover it?
> 
> When I tried to rebase this, git said it skipped because it was already applied; a clean rebase from 1 commit to 0 commits.
> 
> I've seen it happen before that GitHub will show a diff based on the merge _base_, not the actual merge as it would happen. That's probably what's going on with this PR.

Apologies. You are correct. This PR can indeed be closed.
