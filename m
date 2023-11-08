From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackage: make nodejs overridable
Date: Wed, 08 Nov 2023 21:58:18 +0000
Message-ID: <265171.r1721346439@nixpkgs.nixlore.dev>
In-Reply-To: <265171@nixpkgs.nixlore.dev>
References: <265171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265171#pullrequestreview-1721346439
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of this change, but could you add the argument to the buildNpmPackage docs?

Thank you!

It also might be worth doing a treewide change to update existing usages of `(buildNpmPackage.override { nodejs = ...; }) { ... }` too, but I won't make you do that in this PR :)
