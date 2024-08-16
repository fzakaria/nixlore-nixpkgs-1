From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.dkjson: fix hashes
Date: Fri, 16 Aug 2024 04:54:40 +0000
Message-ID: <333779.c2292805740@nixpkgs.nixlore.dev>
In-Reply-To: <333779@nixpkgs.nixlore.dev>
References: <333779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333779#issuecomment-2292805740
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Frankly I am a little disappointed that none of @GaetanLepage or the reviewers @mrcjkb and @al3xtjames seem to consider the potential for a supply chain attack. Or did you just not write the investigation down here?

I didn't suspect a supply chain attack as I couldn't reproduce the new hash. I manually downloaded the source tarball and verified that it matched the previous hash (see my report in https://github.com/NixOS/nixpkgs/issues/333761), hence why I approved this PR.
