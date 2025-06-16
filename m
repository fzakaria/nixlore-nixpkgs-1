From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generic-builder: optimize - reduce execve calls when sourcing
Date: Mon, 16 Jun 2025 12:05:45 +0000
Message-ID: <417132.r2931863085@nixpkgs.nixlore.dev>
In-Reply-To: <417132@nixpkgs.nixlore.dev>
References: <417132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417132#pullrequestreview-2931863085
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I love this!

One request: please put this new test in `tests.stdenv`, as that's what I run in order to see whether all parts of the stdenv work. The generic builder is an integral part of the stdenv in my view.

For the performance test, consider using `hyperfine`.

For the non-performance section of the test, please extract it into its own test. It's not performance testing -- it's correctness!
