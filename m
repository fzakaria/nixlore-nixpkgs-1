From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resources: 1.7.0 -> 1.7.1
Date: Wed, 15 Jan 2025 19:07:11 +0000
Message-ID: <363218.c2593732720@nixpkgs.nixlore.dev>
In-Reply-To: <363218@nixpkgs.nixlore.dev>
References: <363218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363218#issuecomment-2593732720
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are the normal rules about backporting?

The backport criteria is documented [here](https://github.com/NixOS/nixpkgs/blob/69b5cebd7cc197ee5885fa694465039c42a5c8dc/CONTRIBUTING.md#changes-acceptable-for-releases) in the contributing guide

> When does someone decide to backport or not?

Assuming a change meets the above criteria, anyone with perms can add the backport label to a PR. Objections can then be raised in the subsequent PR, but most of the time it'll go through if there are no breaking changes :)

> can we still backport this to stable?

So in this case, 100%

(I also try to backport all of these minor bumps, so thanks for pointing out that this was missed)
