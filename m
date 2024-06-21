From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quickemu: bugged release that is resolved on latest revision
Date: Fri, 21 Jun 2024 22:10:39 +0000
Message-ID: <321384.c2183528394@nixpkgs.nixlore.dev>
In-Reply-To: <321384@nixpkgs.nixlore.dev>
References: <321384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321384#issuecomment-2183528394
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know of any official policy on this.

My opinion:

If it's a single commit that fixes the issue, you can add a patch.
If it's spread out over multiple commits, use current unstable, but that may introduce other unknown regressions and breaking changes.

And in any case we'd go back to the release tag on the next release.
