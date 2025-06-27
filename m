From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] honeyfetch: init at 0-unstable-2025-06-27
Date: Fri, 27 Jun 2025 21:32:17 +0000
Message-ID: <420610.c3014394706@nixpkgs.nixlore.dev>
In-Reply-To: <420610@nixpkgs.nixlore.dev>
References: <420610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420610#issuecomment-3014394706
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/ahoneybun/honeyfetch is a 404 to me?
> 
> ```
> $ curl -sIL https://github.com/ahoneybun/honeyfetch | head -n2
> HTTP/2 404
> date: Fri, 27 Jun 2025 21:15:04 GMT
> ```
> 
> You do have a [fork of freshfetch (link to diff at time of writing this comment)](https://github.com/K4rakara/freshfetch/compare/ace04ea8b0eb55d1deee6ad2daa3f45cc913f5ab...ahoneybun:freshfetch:7a857ee5ddf10909c17ee7591a399281ed2a3810), but it doesn't really do much, except for a `nix-store` and `nix-env` query to measure the system closure, which I think could get contributed upstream...
> 
> Also even [freshfetch](https://repology.org/project/freshfetch/versions) only seems to be available in nixpkgs and the AUR, so even the project you are forking is questionable for suitability to nixpkgs at best...
> 
> Thanks for maintaining various cosmic apps in nixpkgs, but I think you're better off using a flake for this application.

I have an PR upstream but there is no movement on any issues:

https://github.com/K4rakara/freshfetch/pull/48

This is not a fork of freshfetch, this is all new code. I would be the maintainer of this package so I don't see the issue.
