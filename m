From: "ppfeister" <ppfeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sherlock: 0-unstable-2024-06-04 -> 0-unstable-2024-06-09
Date: Wed, 10 Jul 2024 17:59:29 +0000
Message-ID: <313395.c2221127736@nixpkgs.nixlore.dev>
In-Reply-To: <313395@nixpkgs.nixlore.dev>
References: <313395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313395#issuecomment-2221127736
X-GitHub-Login: ppfeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't expect this in my notifications today

We've just adopted properly tagged releases [[ref]](https://github.com/sherlock-project/sherlock/releases/tag/v0.15.0), in case that makes it easier for y'all to maintain. No more nonsense version numbers or git refs are needed, with some better feature/bug consistency across package managers. Well, I suppose a hash is still needed for integrity, but sometimes that's automated.

A bit easier to see when updates are needed as well, probably.
