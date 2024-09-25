From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Wed, 25 Sep 2024 04:47:36 +0000
Message-ID: <327982.c2372942363@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2372942363
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I've been waiting 2 weeks for the flake to be updated, really hope either the flake gets updated or Zen becomes a Nixpkg
> 
> > 
> 
> > There is a PR that is open for more than a week and you can use it as your input
> 
> 
> 
> Quick install into nix profile to play with it:
> 
> ```sh
> 
> nix profile install github:ch4og/zen-browser-flake
> 
> zen
> 
> ```
> 
> 
> 
> The Zen folks release fast, the PRs already out of date :fast_forward: , but thanks. :beer: 
> 
> 

It just got updated by the person who made the PR! Try using this fork as your input: https://github.com/ch4og/zen-browser-flake

In the future, if the release is too slow for you, it's very simple to update:

1. Fork the flake
2. Update the version to its new version number
3. Update the hash using nix-prefetch tools 

You can see how they did it in the PR. It's a few lines to change :) 

EDIT: That is of course implying that the build system didn't change in the mean-time. If it does, you'd have to obviously rewrite it but for 99% of cases it should be just fine.
