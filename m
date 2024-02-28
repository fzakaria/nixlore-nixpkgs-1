From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.spacy: 3.7.3 -> 3.7.4
Date: Wed, 28 Feb 2024 16:38:30 +0000
Message-ID: <289693.c1969387798@nixpkgs.nixlore.dev>
In-Reply-To: <289693@nixpkgs.nixlore.dev>
References: <289693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289693#issuecomment-1969387798
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebase onto master: done.  However, dependency `textnets` still isn't building; [#291938](https://github.com/NixOS/nixpkgs/pull/291938) fixes it and is awaiting review.

I can reactivate this PR once textnets lands.

Question for future reference: is is better to patch the broken dependencies in their own PRs, or should I have patched them in this PR? (Patched: `florin` and `textnets` for broken builds.)
