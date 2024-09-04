From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sddm: a bunch of kwin-related fixes
Date: Wed, 04 Sep 2024 12:42:51 +0000
Message-ID: <337749.c2328894837@nixpkgs.nixlore.dev>
In-Reply-To: <337749@nixpkgs.nixlore.dev>
References: <337749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337749#issuecomment-2328894837
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's very strange as I have been using kwin with sddm from before 295839 and I have no manual provisions for `layer-shell-qt`. Smells like an impurity somewhere.
