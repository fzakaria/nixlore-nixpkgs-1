From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ghostty: init
Date: Mon, 03 Mar 2025 15:11:00 +0000
Message-ID: <383728.c2694717072@nixpkgs.nixlore.dev>
In-Reply-To: <383728@nixpkgs.nixlore.dev>
References: <383728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383728#issuecomment-2694717072
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please, keep this civil and leave out the passive aggressiveness, otherwise this PR would meet the same fate as the other PR. It reflects very poorly on you, @linsui, that your behavior has seen no improvement since. Keep that attitude to yourself. @jcollie please try to maintain a cooperative atmosphere in this thread and consider others' opinions with due respect.

I'm not opposed to the idea of a wrapper but I agree the Ghostty derivation itself shouldn't be where it's injected, and the wrapper should be local to the Ghostty module. Lots of people already use Ghostty without a wrapper and I don't see why that they should go through an indirection.
