From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpipe: 1.7.3 -> 1.7.13
Date: Wed, 10 Jan 2024 23:03:56 +0000
Message-ID: <280124.c1885885538@nixpkgs.nixlore.dev>
In-Reply-To: <280124@nixpkgs.nixlore.dev>
References: <280124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280124#issuecomment-1885885538
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be better to just open a new PR and close this one, if only for avoiding commits containing partially broken versions of the package. AFAIK r-ryantms PRs are usually closed whenever the version bump is more involved than just recalculating the hash, or it somehow does it incorrectly.
