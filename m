From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.11 backport] xpra 6.1.3 -> xpra 6.2.5
Date: Wed, 19 Mar 2025 18:01:08 +0000
Message-ID: <390668.c2737568734@nixpkgs.nixlore.dev>
In-Reply-To: <390668@nixpkgs.nixlore.dev>
References: <390668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390668#issuecomment-2737568734
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, that's an oversight on my part. I thought the commit was already in master.
> 
> We usually backport a commit that has been on the master branch. We usually do backports in two ways:
> 
>     * By adding the label "backport-release-24.11" which triggers the CI to automatically backport after the PR to master is merged. Note that this method may only be used by Nixpkgs maintainers (not necessarily commiters who has write access)
> 
>     * By manually cherry picking the commit with `-x` flag.

I did the cherry picking. The reason was that 1. there were conflicts that I had to manually sort out, and 2. the nixpkgs docs said I need "sufficient permissions" (maybe should be clarified) to automatically backport PRs.
