From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Reinstate overriding across whole package set
Date: Sun, 15 Sep 2024 09:19:25 +0000
Message-ID: <341855.c2351487653@nixpkgs.nixlore.dev>
In-Reply-To: <341855@nixpkgs.nixlore.dev>
References: <341855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341855#issuecomment-2351487653
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` which successfully dropped me into a shell, and I've tested this works for my purposes.

/cc other reviewers of #325175 who may me interested: @paparodeo @reckenrode @alyssais
