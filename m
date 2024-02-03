From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sat, 03 Feb 2024 19:03:56 +0000
Message-ID: <285089.r1861099233@nixpkgs.nixlore.dev>
In-Reply-To: <285089@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#pullrequestreview-1861099233
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Whew! Looks mostly great. I think I want:

1. Not to throw away the parse error.
2. Move `indoc` to dev-dependencies.
3. Clarify a couple bail-vs. Ok(None) choices

... and I'm super sold.

Thanks for this work.
