From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove with lib from meta
Date: Thu, 09 Jan 2025 00:34:41 +0000
Message-ID: <371862.c2578953876@nixpkgs.nixlore.dev>
In-Reply-To: <371862@nixpkgs.nixlore.dev>
References: <371862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371862#issuecomment-2578953876
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about using `with lib.maintainers;` for the meta.maintainers list?

For these trivial cases where you use with to define a list it's fine.

The problem is when you add basically a with with an attrset inside, or with nested structures (that's how I am modeling the lint rule until I can think on something better.

BTW the chungus PR is not meant to be merged at once but be dismembered into small PRs that anyone can use the chungus to have a starting point and tweak possible issues.

The chungus approach was much simpler to flow through the process. I can in one hour edit like thousands of files and use substitution (I copypasted substituteInPlace to my bashrc-like scheme) for some simple replacement scenarios.
