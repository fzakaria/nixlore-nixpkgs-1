From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should "unused code" that are "useful" in a file be removed (or commented out)?
Date: Wed, 31 Jul 2024 03:13:37 +0000
Message-ID: <331085.c2259556532@nixpkgs.nixlore.dev>
In-Reply-To: <331085@nixpkgs.nixlore.dev>
References: <331085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331085#issuecomment-2259556532
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be clear, the pattern is to provide a default value for an argument (`{ pname ? "foo" }@args: ...`) and try to use that default value through `or` (`bar = args.pname or "foobar"`).

So maybe this should be identified in another *tidy* check.
