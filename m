From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ath{10,11,12}k-firmware: init
Date: Tue, 27 May 2025 06:11:55 +0000
Message-ID: <406698.c2911226761@nixpkgs.nixlore.dev>
In-Reply-To: <406698@nixpkgs.nixlore.dev>
References: <406698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406698#issuecomment-2911226761
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gotcha, thanks for clarifying! The "can diverge from upstream" bit in the original comment is what got me curious, since that sounded like more than just "sometimes are a little newer".

I don't do wireless as part of my job or anything, but I would have found this slightly useful recently myself. As I said, I ended up writing my own version of this,  but worse ([just off in my fork](https://github.com/euank/nixpkgs/commit/1ff5d8fd4696c7ac36b3b3cf85be333a86525248)), and it woulda saved me a good 10 minutes if this was already upstream.

I guess that's a data-point in favor of this, though I don't feel super strongly since it also wasn't too big of a deal to hack it out when I wanted to test a newer firmware for something.
