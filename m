From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tailscale: add `state` option
Date: Sun, 18 Feb 2024 20:19:39 +0000
Message-ID: <289431.c1951434726@nixpkgs.nixlore.dev>
In-Reply-To: <289431@nixpkgs.nixlore.dev>
References: <289431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289431#issuecomment-1951434726
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I tried to implement the more flexible `state` option, but the module system is defeating me:
> > ` error: value is null while a set was expected`
> > I don't get it, please send help. 🙏
> 
> So if the value is null then just omit the `--state` flag so that it uses the tailscale default (use `lib.optionalString`). There actually is a PR (created around the same time) to add an option to pass extra flags so we'll likely want to merge these efforts. #289386

Can you check the diff? That's indeed what I tried to do.

I'll take a look at #289386. While I wouldn't mind having a specific flag, it may be redundant with that PR.
