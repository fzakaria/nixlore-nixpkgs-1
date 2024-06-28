From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: provide a $libgcc/$target/lib -> $libgcc/lib symlink
Date: Fri, 28 Jun 2024 07:23:59 +0000
Message-ID: <316334.c2196304107@nixpkgs.nixlore.dev>
In-Reply-To: <316334@nixpkgs.nixlore.dev>
References: <316334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316334#issuecomment-2196304107
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this one resolves the bloat issue for me, as well as for another person ~ #316114 (comment) Thanks!
Is there anything stopping this from being merged? It kind of got lost among other PRs, but should be good to go, especially when it doesn't cause massive rebuilds.
