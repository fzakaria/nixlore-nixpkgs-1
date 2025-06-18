From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vectorcode: fails to start bundled chromadb
Date: Wed, 18 Jun 2025 12:51:03 +0000
Message-ID: <415770.c2984071751@nixpkgs.nixlore.dev>
In-Reply-To: <415770@nixpkgs.nixlore.dev>
References: <415770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415770#issuecomment-2984071751
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After running `nix flake update`, I'm now getting this error on `nixos-rebuild`
>
> ```
> >  chromadb<=0.6.3 not satisfied by version 1.0.12
> ```
>
> Looks like it's been mentioned in https://github.com/NixOS/nixpkgs/pull/416834#discussion_r2153541359  , wait and see

Yes, this is fixed by https://github.com/NixOS/nixpkgs/pull/417720. You just need to wait for it to reach your unstable channel and update again.

There are also ways to try out a PR early, but I won't go into them here.
