From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: add mapCartesianProduct function
Date: Mon, 25 Mar 2024 21:20:41 +0000
Message-ID: <298680.r1958799006@nixpkgs.nixlore.dev>
In-Reply-To: <298680@nixpkgs.nixlore.dev>
References: <298680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298680#pullrequestreview-1958799006
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please also separate each change into a separate commit, e.g.:
- Renaming `cartesianProductOfSets`
- Tree-wide replacement
- Introducing `mapCartesianProduct` and introducing its tests
- Tree-wide replacement
- Applying lints
