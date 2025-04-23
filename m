From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] ovftool: 4.6.2 -> 4.6.3
Date: Wed, 23 Apr 2025 16:15:59 +0000
Message-ID: <401050.c2824835749@nixpkgs.nixlore.dev>
In-Reply-To: <401050@nixpkgs.nixlore.dev>
References: <401050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401050#issuecomment-2824835749
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could see either way, because two of the guidelines for backports contradict each other

Pedantically, the actual guideline given is "backwards-compatible changes". "Security fix" and "Minor version with no breaking changes" are examples of changes that typically meet this guideline, not categories that are always considered to meet it. EULA acceptance is not backwards-compatible, so a literal reading of the guideline goes against this backport.

Now, the rules are made for the maintainers, not the maintainers for the rules, so that doesn't mean this shouldn't be merged. But it would be a judgment call from a senior maintainer based on whether the security threat is worth breaking users (knowing that the error message explains how to fix it).
