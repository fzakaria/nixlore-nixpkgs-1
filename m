From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] editline: enable sigstop
Date: Sun, 26 May 2024 22:01:13 +0000
Message-ID: <314657.c2132409098@nixpkgs.nixlore.dev>
In-Reply-To: <314657@nixpkgs.nixlore.dev>
References: <314657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314657#issuecomment-2132409098
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok for Nix. Other language repls like Python and GHC behave like this to.
Did you test `jush`? It's a shell, and I don't think shells should suspend on `^Z`.
