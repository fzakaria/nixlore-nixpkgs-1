From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (pkgsStatic.perl): Patch Perl to avoid duplicate symbols with musl
Date: Sat, 18 May 2024 13:55:25 +0000
Message-ID: <299623.c2118832859@nixpkgs.nixlore.dev>
In-Reply-To: <299623@nixpkgs.nixlore.dev>
References: <299623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299623#issuecomment-2118832859
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YoshiRulz Have you tried running several times? I can only reproduce it once every ~10 tries, e.g. with `nix shell -vL  github:NixOS/nixpkgs/63d7ba59d7d67d07b60729c2fb3b2f6653ebc345#pkgsStatic.perl -c bash -c 'while perl -V; do true; done;'`

That segv wouldn't block a merge though, would it?
