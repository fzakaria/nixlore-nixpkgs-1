From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] netdata: fix darwin; cleanup; 1.47.0 -> 1.47.1
Date: Fri, 13 Sep 2024 00:13:18 +0000
Message-ID: <341472.c2347442609@nixpkgs.nixlore.dev>
In-Reply-To: <341472@nixpkgs.nixlore.dev>
References: <341472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341472#issuecomment-2347442609
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Two requests:
> 
>     1. Consider bumping to 1.47.1 (just released)
> 
>     2. Please squash your commits per [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

I would like to keep the logical units of operations separate, as I do it most PRs so that no-ops don't need to be reverted if a breaking change happens in the main commit with logical changes.
