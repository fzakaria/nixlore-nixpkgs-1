From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/compare: Bring back nix stats comparison
Date: Wed, 02 Apr 2025 07:05:23 +0000
Message-ID: <395113.c2771529531@nixpkgs.nixlore.dev>
In-Reply-To: <395113@nixpkgs.nixlore.dev>
References: <395113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395113#issuecomment-2771529531
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not clear what we're comparing. Any chance we could put up reports for these?
> 
>     1. evaluating (all?) packages
> 
>     2. a realistic desktop configuration
> 
> 
> Bonus points: 3. a basic server configuration

Absolutely I think we should have that. Instead of these context-less numbers hanging around.
If we stick with outputting the result into the `step-sumary` we might run into limits (1024k filesize max).

I would incorporate your review points into this PR. But wouldn't pack more features yet and see how it works with this basic setup. 

cc @infinisil any way of putting longer performance reports somewhere? Maybe use artifacts and have a link collection then?
Just playing with some ideas if we go ahead to implement roberts suggestions later on.
