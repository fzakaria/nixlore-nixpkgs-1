From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.30.1+k3s1 -> 1.30.2+k3s2
Date: Tue, 09 Jul 2024 17:15:33 +0000
Message-ID: <325894.c2218263165@nixpkgs.nixlore.dev>
In-Reply-To: <325894@nixpkgs.nixlore.dev>
References: <325894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325894#issuecomment-2218263165
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is update script not working?
> 
> I used the update script for this PR, but build was failing on master until go 1.22.4 got merged from staging. I am sure the bot would have caught it eventually, but I figured I would create it since I was checking.

Whenever the bot is not proposing PRs, we have to check update script logs, like:
> https://r.ryantm.com/log/k3s/2024-07-06.log

The release is missing from [commit message](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions):

> Release: https://github.com/k3s-io/k3s/releases/tag/v1.30.2%2Bk3s1

I'll just run tests and we can have this merged shortly, after CI.
