From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: fix mount regression
Date: Wed, 14 May 2025 16:25:23 +0000
Message-ID: <405952.c2880844410@nixpkgs.nixlore.dev>
In-Reply-To: <405952@nixpkgs.nixlore.dev>
References: <405952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405952#issuecomment-2880844410
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The only way would be to apply the patch yourself.
> 
> Is there a way to do that on current `nixos-unstable` without pinning the PR latest commit?

You would either need to create an overlay or fork nixpkgs and cherry-pick this commit to `nixos-unstable`. Keep in mind that you must rebuild a bunch of packages when changing `util-linux`.
