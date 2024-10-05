From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Sat, 05 Oct 2024 19:47:23 +0000
Message-ID: <325824.c2395171075@nixpkgs.nixlore.dev>
In-Reply-To: <325824@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#issuecomment-2395171075
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looks good overall, but it won't be useful to anyone to merge this without a module added at the same PR.
> 
> Not sure I agree, you can just host it using a normal reverse-proxy. I will be submitting a module in a separate PR, but it is not ready yet.

How is that going @pinpox ? I'm also very interested to know how exactly do you use this package, maybe we can decide on an alternative solution to this dilemma. 

I'd recommend you to decouple the `museum: fix version` commit, as we can and should merge it either way. Also, the rest of commits introducing the package `ente-web`, should be squashed to a single one. If a module will be added eventually, it should be added in a 2nd commit.
