From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cross-seed: should `settings` default to values from `cross-seed gen-config`
Date: Sun, 13 Apr 2025 09:11:24 +0000
Message-ID: <398305.c2799872283@nixpkgs.nixlore.dev>
In-Reply-To: <398305@nixpkgs.nixlore.dev>
References: <398305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398305#issuecomment-2799872283
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea. I think in general those could just be set as defaults in the module, it's not like we need to run gen-config at build time.

Feel free to make a PR!
