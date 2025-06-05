From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: Restrict canExecute on Darwin to the same darwinPlatform
Date: Thu, 05 Jun 2025 16:31:01 +0000
Message-ID: <414268.c2945178383@nixpkgs.nixlore.dev>
In-Reply-To: <414268@nixpkgs.nixlore.dev>
References: <414268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414268#issuecomment-2945178383
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, AI reviews from GitHub 🤢 

Looking to @emilazy and @reckenrode to ack/nack this. 

The boolean expression is complicated enough that I personally would like to replace it with a let / in block with named subexpressions and commentary attached to each case, then summing them all up with `&&` or `builtins.all` at the end.
