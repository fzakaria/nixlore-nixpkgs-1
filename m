From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quodlibet: fix build; python.senf: init at 1.5.0
Date: Sun, 11 Aug 2024 09:57:30 +0000
Message-ID: <333086.c2282701792@nixpkgs.nixlore.dev>
In-Reply-To: <333086@nixpkgs.nixlore.dev>
References: <333086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333086#issuecomment-2282701792
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Commits [38a8afb](https://github.com/NixOS/nixpkgs/commit/38a8afb747cc952abc440d62bce5ac2451ef1204) and [211dc5b](https://github.com/NixOS/nixpkgs/commit/211dc5b6687d765ad636a8914cf14a18d472fb59) from #326924 still have changes that are not incorporated into this PR.
> 
> So, I see two options here:
> 
>     1. Merging [quodlibet: clean up, alternative fix for Python 3.12 #326924](https://github.com/NixOS/nixpkgs/pull/326924), then rebasing this PR on top of those changes.
> 
>     2. Cherry-picking the first two or three commits (so, excluding the one commit with the patches) from [quodlibet: clean up, alternative fix for Python 3.12 #326924](https://github.com/NixOS/nixpkgs/pull/326924), then closing it.

First option looks good to me. I'll go ahead and review/merge it.
