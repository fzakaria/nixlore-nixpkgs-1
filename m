From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [BACKPORT]bilibili: 1.15.2-2 -> 1.16.1-3
Date: Sun, 12 Jan 2025 11:04:04 +0000
Message-ID: <372922.c2585687878@nixpkgs.nixlore.dev>
In-Reply-To: <372922@nixpkgs.nixlore.dev>
References: <372922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372922#issuecomment-2585687878
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is only a backport.

I know. My comment specifically targets a backport.

Also read the contributing guide about backports: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes

The `git cherry-pick -x ...` is mentioned there explicitly.

You have content of 3 PRs squashed into a single commit - that makes it incredibly hard to verify.
