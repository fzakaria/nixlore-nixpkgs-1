From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.unbound-generics: Unmark broken
Date: Tue, 24 Dec 2024 23:19:05 +0000
Message-ID: <367503.c2561486576@nixpkgs.nixlore.dev>
In-Reply-To: <367503@nixpkgs.nixlore.dev>
References: <367503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367503#issuecomment-2561486576
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regenerate-transitive-broken-packages.sh is unnecessary, regenerate-hackage-packages.sh (without --fast) runs it already.

My comment was purely informational, I assume you are somehow interested in this package and possibly related ones.
