From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor: Add missing debug package
Date: Sun, 03 Dec 2023 15:54:12 +0000
Message-ID: <271862.c1837523589@nixpkgs.nixlore.dev>
In-Reply-To: <271862@nixpkgs.nixlore.dev>
References: <271862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271862#issuecomment-1837523589
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without this package, setting DEBUG=1 will crash tandoor on startup

That's _kind of_ the point. This is a *debug* package, it shouldn't be included in the package by default.

You could add it to `passthru.debug-packages` or something like that, if you want. And then use it in your config.
