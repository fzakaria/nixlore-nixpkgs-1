From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Parcel doesn't work
Date: Mon, 21 Oct 2024 17:00:30 +0000
Message-ID: <350139.c2427256804@nixpkgs.nixlore.dev>
In-Reply-To: <350139@nixpkgs.nixlore.dev>
References: <350139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350139#issuecomment-2427256804
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, but: I don't have a package-lock.json or even a package.json. I'm just trying to run `parcel` from nixpkgs, and it's busted, seems like. From what I can tell, it's in nixpkgs via adding it to a list of packages to be generated automatically? I'm looking at `pkgs/development/node-packages/node-packages.json` which seems to be how parcel comes in.

@SuperSandro2000 I'm sorry to bug you with this, but you're the closest thing I can find to a maintainer here. Is there not a proper npm maintainer/team?

I guess I could try doing my own node2nix or buildNpmProject attempt with parcel; I mostly just wanted to try it out - I do a little front-end work, but I'm not specialized enough to keep up with the NPM ecosystem. I'd hoped Parcel would live up to it's promise of being a zero-config build pipeline.
