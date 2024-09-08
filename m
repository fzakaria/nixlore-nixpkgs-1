From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Sun, 08 Sep 2024 13:43:36 +0000
Message-ID: <335751.c2336692089@nixpkgs.nixlore.dev>
In-Reply-To: <335751@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#issuecomment-2336692089
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > also we should make this a generic or something as there is dev version of cargo tauri cli.
> 
> Not sure how well that would work given the breaking changes now (and possibly in the future) in Tauri v2 from v1. I would consider these hooks to be pretty flexible though, so if there aren't that many breaking changes related to the build I doubt it would be hard to implement
> 
> > And we should start supporting it as it's in rc.
> 
> That would be best in another PR

https://v2.tauri.app/blog/tauri-2-0-0-release-candidate/
https://v2.tauri.app/blog/roadmap-to-tauri-2-0/

There won't be any breaking changes in RC according to this so I think it's best to do it in this pr tbh
