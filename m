From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/strings: Add makeIncludePath
Date: Mon, 25 Mar 2024 18:07:22 +0000
Message-ID: <296237.r1958456324@nixpkgs.nixlore.dev>
In-Reply-To: <296237@nixpkgs.nixlore.dev>
References: <296237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296237#pullrequestreview-1958456324
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It looks good to me, but it's unfortunate that all `makeSearchPath` functions are entirely untested, and I'd rather not merge new untested code (also in the new [`lib` contribution guidelines](https://github.com/NixOS/nixpkgs/tree/master/lib#write-tests)).

So could you write some tests for these functions? `lib/tests/misc.nix` should work here
