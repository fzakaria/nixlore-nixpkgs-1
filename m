From: "fbettag" <fbettag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Transmission: add `darwin` .dmg and .app
Date: Thu, 31 Oct 2024 00:32:11 +0000
Message-ID: <352502.c2448737121@nixpkgs.nixlore.dev>
In-Reply-To: <352502@nixpkgs.nixlore.dev>
References: <352502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352502#issuecomment-2448737121
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we not build the macOS UI for Transmission? I think it should be quite easy to do so, and I would prefer it to bifurcating things with a new binary package like this, which tends to cause issues (the Signal packaging is quite a pain to deal with right now).

Nope. At least when i install transmission_4, i get a gtk'ish looking UI (on Seqoia).

Edit: just checked, i only get the cli version
