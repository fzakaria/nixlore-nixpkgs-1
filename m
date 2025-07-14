From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spamassassin
Date: Mon, 14 Jul 2025 11:40:35 +0000
Message-ID: <401737.c3069166215@nixpkgs.nixlore.dev>
In-Reply-To: <401737@nixpkgs.nixlore.dev>
References: <401737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401737#issuecomment-3069166215
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It fails on a single machine out of three I tested on, although the failures are locally-consistent.

That's very interesting. Are there any obvious differences between those machines?  Another possibility could be that it's caused by some non-reproducibility in one of one of SpamAssassin's dependencies. You could try checking for differences in output hashes of all of the spamassassin drv's requisites.
