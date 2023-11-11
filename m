From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] texlive.combine: ensure rungs is available in bin
Date: Sat, 11 Nov 2023 16:54:55 +0000
Message-ID: <266856.r1726087408@nixpkgs.nixlore.dev>
In-Reply-To: <266856@nixpkgs.nixlore.dev>
References: <266856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266856#pullrequestreview-1726087408
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The change looks reasonable to me, but can't really judge.

I tried to test the PR with
```bash
nix-shell -p nixpkgs-review --run "nixpkgs-review pr 266856"
```
but it requires to build a very large number of derivations, and so I gave up. Any better way?

Reviewed-by: fedeinthemix <fedeinthemix@users.noreply.github.com>
