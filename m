From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xdg-desktop-portal
Date: Mon, 19 Aug 2024 00:50:23 +0000
Message-ID: <335612.c2295475973@nixpkgs.nixlore.dev>
In-Reply-To: <335612@nixpkgs.nixlore.dev>
References: <335612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335612#issuecomment-2295475973
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant I mean we shouldn't read this actually, according to https://github.com/NixOS/nix/issues/4327 . That was a bug caused by nix. I think the best way is disabling this test.

Anyway, I just use linux-zen-6.10.1 without any rebuild just from cache. I do not think It has anything to do with my kernel config.
