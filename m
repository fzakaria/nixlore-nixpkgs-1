From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: added nftables support
Date: Wed, 30 Sep 2026 10:12:10 +0000
Message-ID: <364313.c5909145495@nixpkgs.nixlore.dev>
In-Reply-To: <364313@nixpkgs.nixlore.dev>
References: <364313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364313#issuecomment-5909145495
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Saiv46, thanks for working on this! In case my review read as a rejection, it wasn't meant as one: with the three suggested changes, both the nftables and the iptables paths worked in my VM tests, so this is close to done.

Would you like to reopen it with those changes? I also wrote a NixOS test that covers both firewall backends, and I'm happy to add it to your PR.

If you'd rather not spend more time on it, would you mind if I carried it on in a new PR? I'd keep both of your commits as they are, authored by you, put the fixes and the test in separate commits on top, and link back here. If I don't hear back by October 7, I'll go ahead with the new PR.

Disclosure: drafted with help from Claude Code (Claude Opus 5.5).
