From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix slither-analyzer by upgrading its python dependencies | slither-analyzer: 0.10.1 -> 0.10.2
Date: Sun, 24 Mar 2024 18:39:10 +0000
Message-ID: <298687.c2016898395@nixpkgs.nixlore.dev>
In-Reply-To: <298687@nixpkgs.nixlore.dev>
References: <298687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298687#issuecomment-2016898395
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> eth-keys is missing passthru.optional-dependencies, so is rlp

Hmm, I don't know what to do exactly. I didn't intend to be the packager of these packages.

Would you be okay merge them now, since they should be strictly not worse than before?


Or: suggest the changes, I can do rebasings.
