From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.woob
Date: Mon, 21 Apr 2025 21:11:25 +0000
Message-ID: <399969.c2819513897@nixpkgs.nixlore.dev>
In-Reply-To: <399969@nixpkgs.nixlore.dev>
References: <399969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399969#issuecomment-2819513897
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can see on https://gitlab.com/woob/woob, there isn't yet any `woob` version (neither a released one, nor one in development) declaring a 14.x version of `rich` as acceptable, nor do I see any plans in their issue tracker up bump the `rich` dependency version upper bound.

This seems understandable to me, as according to https://rich.readthedocs.io/en/latest/ and https://rich.readthedocs.io/en/stable/, while the *latest* version of `rich` is 14.0.0, the latest *stable* version of `rich` is still 13.6.0.

Do we have any software in NixPkgs depending on a `rich` version greater than 13.6.0? If not, would it be an option to roll `rich` back to that stable version, @risicle?
