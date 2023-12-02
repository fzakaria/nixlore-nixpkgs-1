From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.fetchtorrent: add license
Date: Sat, 02 Dec 2023 04:18:20 +0000
Message-ID: <271562.c1837033186@nixpkgs.nixlore.dev>
In-Reply-To: <271562@nixpkgs.nixlore.dev>
References: <271562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271562#issuecomment-1837033186
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was only hoping to mark it free in the prior PR, and ended up on [Wikipedia](https://en.wikipedia.org/wiki/The_Wired_CD#Licenses) which lists the license. Interpreting the license myself I'd say it is safe for non-transformative redistribution, which is what we do here for the tests, but other licenses in `licenses.nix` marks creative commons non-commersial as unfree which is what i ultimately when with.

The context for `licenses.nix` and the fetchtorrent tests however may be different, which may justify marking it free.
