From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `nixVersions.{git,nix_2_25_meson}`: init
Date: Wed, 26 Feb 2025 15:56:36 +0000
Message-ID: <359030.c2685488995@nixpkgs.nixlore.dev>
In-Reply-To: <359030@nixpkgs.nixlore.dev>
References: <359030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359030#issuecomment-2685488995
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Bumping the git source isn't going to cut it because it needs to be meson since about 2.26. We did merge [2.26](https://github.com/NixOS/nixpkgs/pull/375856), but `git` is still out of date and needs to be upgraded to either reuse those "meson" expressions, or have its own copy of them.
> > 
> > 
> > What's the optimal solution? I don't think we should have git in nixpkgs with it being super out of date :P.
> 
> Yeah probably we should drop it.

I would prefer to keep it personally, I know some people who used it (including me) :P using latest rn.
