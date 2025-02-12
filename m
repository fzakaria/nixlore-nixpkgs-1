From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nix, boehmgc}: fix build on OpenBSD
Date: Wed, 12 Feb 2025 22:28:07 +0000
Message-ID: <381569.c2654979459@nixpkgs.nixlore.dev>
In-Reply-To: <381569@nixpkgs.nixlore.dev>
References: <381569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381569#issuecomment-2654979459
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhelmot descriptions in commit messages :)

For Nix, that is for a very old version right? Happy to land it, but I hope that the newer versions are working out of the box?

For boehmgc, is there something about that package in particular that needs this symbol? Just wondering why without doing the blanket thing for all packages, we still need to do for one package.
