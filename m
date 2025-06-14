From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: 2.1.2 -> 3.0.9
Date: Sat, 14 Jun 2025 17:19:54 +0000
Message-ID: <415707.c2972892721@nixpkgs.nixlore.dev>
In-Reply-To: <415707@nixpkgs.nixlore.dev>
References: <415707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415707#issuecomment-2972892721
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what i've seen, the output comes fast

> While the completion commands are quick i'm not entirely comfortable with a timeout of 1, a slow builder would then be prone to produce empty completions making the build unreproducible

I bumped `timeout` from `1` to `3`

But the argument can still apply : an even slower builder could have a timeout
