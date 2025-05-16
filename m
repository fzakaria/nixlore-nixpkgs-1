From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: manage the "by: package-maintainer" label
Date: Fri, 16 May 2025 20:11:20 +0000
Message-ID: <407465.c2887593165@nixpkgs.nixlore.dev>
In-Reply-To: <407465@nixpkgs.nixlore.dev>
References: <407465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407465#issuecomment-2887593165
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disagree -- I'd moreso argue that this should be added if the author is _a_ maintainer of the package changed, since it's still accurate even if a package has multiple maintainers.

Right, I didn't have this case in mind.

> So let's just do that: if all of the changed packages are all maintained by the author, add it.

Yes!

Or put the other way around: If there is a package changed that the author does **not** maintain, don't add the label.
