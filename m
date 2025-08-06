From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ability to change xserver package
Date: Wed, 06 Aug 2025 08:20:50 +0000
Message-ID: <419940.c3158134884@nixpkgs.nixlore.dev>
In-Reply-To: <419940@nixpkgs.nixlore.dev>
References: <419940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419940#issuecomment-3158134884
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm interested in X11Libre because X.org couldn't be bothered to make a single xorgserver release in the last 5 years. I'd like to finally have TearFree in modesetting and per-monitor DPI properties.

I don't see why Nixpkgs couldn't package it and offer it as an alternative, just because upstream dev may be upleasant or somewhat incompenent. There is all sort of crappy software used by 5 people available in nixpkgs and no one here is proposing of making this the default X implementation.

Anyway, I'll try using the moving my setup to it using the [overlay](https://codeberg.org/takagemacoed/xlibre-overlay) and if it seems stable enough I'll think about making a PR and start maintaining it.
