From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxGTK depends on deprecated libsoup 2
Date: Fri, 11 Apr 2025 22:27:59 +0000
Message-ID: <369710.c2798112730@nixpkgs.nixlore.dev>
In-Reply-To: <369710@nixpkgs.nixlore.dev>
References: <369710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369710#issuecomment-2798112730
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume deprecating the old webkitgtk is just one treewide replace, see what breaks, revert whatever broke. gupnp has the newer abi thing in PRs already, that too would only need bumping in deps. And i can't image libmateweather to be all that rough of a break... So this is definitely an effort that is possible to do.
