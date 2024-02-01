From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: prevent runtime references via __FILE__ but in a reversible manner
Date: Thu, 01 Feb 2024 22:58:37 +0000
Message-ID: <279455.c1922440042@nixpkgs.nixlore.dev>
In-Reply-To: <279455@nixpkgs.nixlore.dev>
References: <279455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279455#issuecomment-1922440042
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposed the tweak as:
- https://github.com/NixOS/nixpkgs/pull/285662

Now it only affects `-fmacro-prefix-map=` (explicit `__FILE__` & co usage in runtime expressions). Debugging and Coverage data should work now. I did a very superficial test for it and it seems to work. Please give it a try.
