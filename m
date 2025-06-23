From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: log rate limits consistently
Date: Mon, 23 Jun 2025 08:05:18 +0000
Message-ID: <419080.c2995376296@nixpkgs.nixlore.dev>
In-Reply-To: <419080@nixpkgs.nixlore.dev>
References: <419080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419080#issuecomment-2995376296
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting! I wasn't expecting apps to have that much higher of a limit.

I guess it makes sense, if that limit is shared across all instances of the app... at least those using an app token instead of an oath token.

Funny how `core` is much higher, but others such as `search` are the same limit as an installation's (30/min).

But good to know a non-oauth app token has its own separate rate limit. 

Thanks for investigating!
