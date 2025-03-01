From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] emacs: mark version < 30 as insecure and tell users to use emacs30
Date: Sat, 01 Mar 2025 22:29:23 +0000
Message-ID: <386238.c2692449300@nixpkgs.nixlore.dev>
In-Reply-To: <386238@nixpkgs.nixlore.dev>
References: <386238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386238#issuecomment-2692449300
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 24.11, after this PR is merged, is it worth the effort of
- patching emacs29 and emacs28 to make them secure again
- and/or bumping default Emacs version to 30?

I do not think there will be many users affected by breaking changes of Emacs 30.  So the main benefit of doing so is to provide epkgs binary cache.

I personally will not do these two things.  PRs are welcome.
