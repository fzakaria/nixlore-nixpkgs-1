From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mediasynclite 0.4.2 -> cleanup
Date: Sat, 23 Aug 2025 13:55:48 +0000
Message-ID: <368448.r3148153279@nixpkgs.nixlore.dev>
In-Reply-To: <368448@nixpkgs.nixlore.dev>
References: <368448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368448#pullrequestreview-3148153279
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm running nixpkgs-review on this right now. Just tried it and I'm able to run it on my machine.

I'm a bit confused as to the commit structure as its shown in the review window. It seems like some of the commits are coming from last year? 

The updated changes should be collapsed into a single refactor commit which we can then merge to master. If the current version on `25.05` is currently broken, then we can also backport it there once that's fixed.
