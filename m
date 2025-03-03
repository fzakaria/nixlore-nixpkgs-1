From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ghostty: init
Date: Mon, 03 Mar 2025 15:32:43 +0000
Message-ID: <383728.c2694781283@nixpkgs.nixlore.dev>
In-Reply-To: <383728@nixpkgs.nixlore.dev>
References: <383728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383728#issuecomment-2694781283
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> your behavior has seen no improvement since

Yes, because my PR is closed before I can make any improvement. :)

> the wrapper should be local to the Ghostty module

This should work, but it's a very uncommon approach. I'm not sure if there is any precedent.

> Lots of people already use Ghostty without a wrapper and I don't see why that they should go through an indirection.

As long as it maintains backwards compatibility they won't even notice this change.
