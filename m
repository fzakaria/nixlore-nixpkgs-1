From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rita: 4.8.0 -> 4.8.1
Date: Wed, 31 Jan 2024 00:31:46 +0000
Message-ID: <276207.c1918148782@nixpkgs.nixlore.dev>
In-Reply-To: <276207@nixpkgs.nixlore.dev>
References: <276207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276207#issuecomment-1918148782
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Given a tool package, how can I know how many are involved? Is there a specific label or something similar that tells me a specific package is a "dependency" of the PR of the tool I'm referring to?
> 
> There's no fixed number or way, but generally you just search for previous updates. Or you can use `git log` to list all the commits touching its files.

So, just to take a simple example. About **dublin-traceroute** I see in PR search only two merged PR. To allow a correct backport, I need only to manually insert the label of backport to those two PRs? Or do I need to do an additional/different thing?
