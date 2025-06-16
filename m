From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: make meta.position overridable
Date: Mon, 16 Jun 2025 23:01:06 +0000
Message-ID: <359191.c2978426589@nixpkgs.nixlore.dev>
In-Reply-To: <359191@nixpkgs.nixlore.dev>
References: <359191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359191#issuecomment-2978426589
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't take the decision to block lightly. I opted to block, since merging this as-is would make https://search.nixos.org _far less_ useful.
https://gist.github.com/pbsds/ccd24294cd6b77ea0c9f48d01b39abc5 via https://github.com/NixOS/nixpkgs/pull/329900#issuecomment-2250297217 is filled with cases where the builder would set `meta.position` to its location instead of the derivation. This might however now be possible to fix for all `lib.extendMkDerivation`-based builders.
