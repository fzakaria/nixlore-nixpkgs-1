From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-land: Rewrite and migrate from elmPackages to pkgs/by-name
Date: Wed, 19 Feb 2025 08:14:48 +0000
Message-ID: <382369.c2667868231@nixpkgs.nixlore.dev>
In-Reply-To: <382369@nixpkgs.nixlore.dev>
References: <382369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382369#issuecomment-2667868231
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @Kranzes is there anything missing? I see this is still ina Draft.
> 
> Should be good now. @zupo wanted to write a test but I just tried to do that and I think it will be quite difficult because of the sandbox, it tries to fetch the packages list from the registry, which requires a network connection.

I was dreading that 😱. In any case, having the test in a later PR is perfectly fine. Thanks again for fixing this!
