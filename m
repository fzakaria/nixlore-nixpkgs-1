From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wrangler
Date: Thu, 09 Nov 2023 16:38:13 +0000
Message-ID: <265653.c1804173304@nixpkgs.nixlore.dev>
In-Reply-To: <265653@nixpkgs.nixlore.dev>
References: <265653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265653#issuecomment-1804173304
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc'ing @cyntheticfox who originally added this derivation

It might just be time to migrate this package to `buildNpmPackage`-based tooling instead of leaving it in the `nodePackages` set that we would very much like to deprecate
