From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.llhttp: fix build
Date: Sat, 12 Jul 2025 08:09:53 +0000
Message-ID: <424520.c3064922695@nixpkgs.nixlore.dev>
In-Reply-To: <424520@nixpkgs.nixlore.dev>
References: <424520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424520#issuecomment-3064922695
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a good reason to have this?
> 
> Imho this is an anti-pattern, since you now make it possible to have a linked-in and linked-to version in the same runtime closure. Consuming a package in this way should be disallowed in nixpkgs, and if you insist on doing that somewhere else you are free to `overrideAttrs` to your heart's content.

It's an opt-in feature, not a opt-out one, and will not happen if you don't override it.  There also seem to be [some instances](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%2F%5C%3F+stdenv.hostPlatform.isStatic%2F&type=code).
