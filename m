From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: drop references to gtk2; pinentry-*: build dependent variant with an override instead of choosing the output
Date: Mon, 15 Jan 2024 10:33:04 +0000
Message-ID: <277221.c1891829027@nixpkgs.nixlore.dev>
In-Reply-To: <277221@nixpkgs.nixlore.dev>
References: <277221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277221#issuecomment-1891829027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do not merge for now since only setting one `enabledFlavor` probably does not provide a proper fallback.

> I vaguely recall that curses was supposed to be a fallback, if gui could not be started. But now the only reference I found is [#71095 (comment)](https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334303343), which is not very informative.

Based on this I am not sure that is even working.
