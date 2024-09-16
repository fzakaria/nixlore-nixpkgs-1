From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib.fetchers: add hash-normalization helpers
Date: Mon, 16 Sep 2024 10:38:47 +0000
Message-ID: <342072.c2352561390@nixpkgs.nixlore.dev>
In-Reply-To: <342072@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072#issuecomment-2352561390
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is ofborg's evaluation perf. report something that can be run standalone?  Cutting ofborg out of the optimization loop would be incredibly helpful, as fast(er) feedback makes one a lot more effective.

PS: Looking at ofborg's source, that seems tightly coupled to its PR-related code, so I guess not... but apparently stats are emitted based on the `NIX_SHOW_STATS` environment variable, so I “just” need to figure out the right rune to make it eval all of nixpkgs, and write some quick statistics & plotting code.
