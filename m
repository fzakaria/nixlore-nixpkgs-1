From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] electron{,-bin}: add passthru.dist attribute and use treewide
Date: Wed, 03 Jul 2024 18:01:59 +0000
Message-ID: <313442.c2206911776@nixpkgs.nixlore.dev>
In-Reply-To: <313442@nixpkgs.nixlore.dev>
References: <313442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313442#issuecomment-2206911776
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The main issue is that if we want to support Darwin, the directory used must be writable... In the case of bruno the original script didn't care about building on Darwin, that's why it just used electron.dist directly.
> 
> I'm not sure we are talking about the same thing quite. `bruno`'s package uses the pattern seen in a few other packages you modified in this PR: For Darwin, it copies electron to its writable build directory. I was suggesting the same change for `bruno` as seen for `feishin` where the Darwin specific code changes from `${electron}/Applications/...` to `${electron.dist}/...`. Not a big deal, just seemed like something you were aiming to do.

Yeah, sorry I misunderstood, since the preview was too small to see the darwin-secific code.
