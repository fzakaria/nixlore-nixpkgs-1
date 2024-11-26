From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix unstable Gentoo patch URLs
Date: Tue, 26 Nov 2024 19:58:13 +0000
Message-ID: <359355.c2501806557@nixpkgs.nixlore.dev>
In-Reply-To: <359355@nixpkgs.nixlore.dev>
References: <359355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359355#issuecomment-2501806557
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’d be nice, yeah. IIRC @alyssais wanted to make `fetchpatch` reject them but `nixpkgs-vet` would be nice since it could theoretically catch them in arbitrarily conditionals (albeit not dynamic assembly of URLs but hopefully reviewers can reject that!).
