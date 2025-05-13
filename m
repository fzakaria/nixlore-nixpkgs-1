From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk4: Fails to cross compile
Date: Tue, 13 May 2025 22:14:28 +0000
Message-ID: <406813.c2878083414@nixpkgs.nixlore.dev>
In-Reply-To: <406813@nixpkgs.nixlore.dev>
References: <406813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406813#issuecomment-2878083414
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would probably suggest having `zint` not build the Qt GUI, since there are no consumers in Nixpkgs, and then creating separate `zint-qt` package that would build it.

Yeah, I can do that. Any ideas on how existing zint Qt frontend users should get notified about this change? Just leaving the `zint` attribute without certian expected binaries sounds like a big breakage. Will a release notes entry be sufficient? Will this land in 25.05 or 25.11?
