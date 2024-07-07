From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix runHook spelling mistakes
Date: Sun, 07 Jul 2024 14:27:40 +0000
Message-ID: <324603.c2212469203@nixpkgs.nixlore.dev>
In-Reply-To: <324603@nixpkgs.nixlore.dev>
References: <324603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324603#issuecomment-2212469203
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About CI, a long time ago rmcgibbo created a bot that looked at a PR and ran nixpkgs-hammering over it. And one of the diagnostics of nixpkgs-hammering was finding runHooks.
> 
> Maybe the idea can be resurrected!

I have some stale code somewhere where i ran nixpkgs-hammer on all of nixpkgs. 
https://pvv.ntnu.no/~pederbs/tmp/merged-issues-report-nixpkgs/0396d3b0fb7f/report-hammering.html

It also checked all links to github issues, pull requests and commits to check if it it has been merged and tagged upstream.
https://pvv.ntnu.no/~pederbs/tmp/merged-issues-report-nixpkgs/0396d3b0fb7f/report-upstream.html

I need to revive that at some point, but i've been swamped recently with research work
