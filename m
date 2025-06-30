From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add Soveu
Date: Mon, 30 Jun 2025 13:19:10 +0000
Message-ID: <421190.c3019128836@nixpkgs.nixlore.dev>
In-Reply-To: <421190@nixpkgs.nixlore.dev>
References: <421190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421190#issuecomment-3019128836
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We generally don't want to merge maintainers entries without them being a maintainer of a package immediately. So this should go in with a PR where you actually become maintainer. Consider the flip-side: When we remove a maintainer from a package, and this maintainer doesn't maintain any packages anymore... we'd remove that maintainer entry, *too*. So in this case.. your maintainer entry would have to be removed immediately again ;)

Note that you don't need to be listed in the maintainers file to do valuable contributions to Nixpkgs, far from it! So once you become want to become a maintainer somewhere, just pick this commit up - and in the meantime keep contributing! Thank you :)
