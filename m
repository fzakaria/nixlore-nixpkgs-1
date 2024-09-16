From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib.fetchers: add hash-normalization helpers
Date: Mon, 16 Sep 2024 08:57:36 +0000
Message-ID: <342072.c2352352965@nixpkgs.nixlore.dev>
In-Reply-To: <342072@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072#issuecomment-2352352965
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the evaluation perf. report, this didn't have a significant impact on memory use, but *may* have made nixpkgs 4% slower to eval, though IDK what's the measurement noise on that metric.

There's a couple potential optimizations I can try, though.
