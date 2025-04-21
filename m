From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telepathy-{logger, gabble}: drop
Date: Mon, 21 Apr 2025 18:42:38 +0000
Message-ID: <400308.c2819234416@nixpkgs.nixlore.dev>
In-Reply-To: <400308@nixpkgs.nixlore.dev>
References: <400308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400308#issuecomment-2819234416
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> telepathy-logger broke on Gcc 14 update and is not used in anything.

This is quick to check on github: https://github.com/search?type=code&q=-repo%3Anixos%2Fnixpkgs+lang%3Anix+-is%3Afork+telepathy-logger

which reveals this 3-month old fix:

https://github.com/poly2it/nixos/blob/ad943afb7f84fc6c92681927f8340c6715dc9229/nixpak/support/telepathy-logger.nix#L4

I'm not advocating to reintroduce it, but just a heads up
