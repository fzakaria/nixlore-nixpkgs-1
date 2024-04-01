From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (pkgsStatic.perl): Patch Perl to avoid duplicate symbols with musl
Date: Mon, 01 Apr 2024 22:37:55 +0000
Message-ID: <299623.c2030696607@nixpkgs.nixlore.dev>
In-Reply-To: <299623@nixpkgs.nixlore.dev>
References: <299623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299623#issuecomment-2030696607
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked that https://github.com/Perl/perl5/commit/ba6e2c38aafc23cf114f3ba0d0ff3baead34328b (merged into blead https://github.com/Perl/perl5/pull/21320) is the same as static-stdenv-5.39.2.patch vendored into this PR.
