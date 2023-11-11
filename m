From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: update pg_query to 4.2.3; fix build
Date: Sat, 11 Nov 2023 09:53:27 +0000
Message-ID: <266597.c1806768605@nixpkgs.nixlore.dev>
In-Reply-To: <266597@nixpkgs.nixlore.dev>
References: <266597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266597#issuecomment-1806768605
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cool -- seem like i should close this PR then.

I wouldn't say that this PR needs to be closed, for as long as there is eventual consistency with upstream, and befit to nixpkgs then win win. 

I was just pointing that upstream first, when possible, to avoid divergence from upstream should be preferred approach.

@purcell at work I have been using gems build by bundler in nix, this solves platform specific gems, and correct handling of bundler environments (eg production only). If I find at least some good use for it in nixpkgs, I will add it in.
