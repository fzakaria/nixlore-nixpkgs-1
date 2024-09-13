From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Fri, 13 Sep 2024 12:05:16 +0000
Message-ID: <335342.c2348795154@nixpkgs.nixlore.dev>
In-Reply-To: <335342@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#issuecomment-2348795154
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We've restored the caching of `github:` and tarball-based store paths, avoiding expensive Nixpkgs copying [DOC Python: python setup.py develop is not used anymore #11285](https://github.com/NixOS/nixpkgs/issues/11285)

(BTW, after correcting the URL it looks like the backport hasn’t hit a 2.24 release yet, right?)
