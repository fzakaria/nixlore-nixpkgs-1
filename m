From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zarf: 0.54.0 -> 0.55.6
Date: Mon, 26 May 2025 10:02:10 +0000
Message-ID: <411043.c2909148265@nixpkgs.nixlore.dev>
In-Reply-To: <411043@nixpkgs.nixlore.dev>
References: <411043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411043#issuecomment-2909148265
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't we need to bump the `src.hash` and `vendorHash` even after changing the version?

https://github.com/zarf-dev/zarf/compare/v0.54.0...v0.55.5
I think the CLI version does not print actual version, it just prints args from ldflags.

After clearing the src.hash in local and run `nix build .#zarf`, it displays `sha256-XpTgX04UD9I43VV4xQ6zVGUBz+Hhk06jDgnAOhQhlBQ=` for 0.55.5

Preferring src.tag might be stable behavior as pointed in https://github.com/NixOS/nixpkgs/pull/388272/files#r2008959169?

ref: https://github.com/NixOS/nixpkgs/pull/405077, https://github.com/NixOS/nixpkgs/pull/388272
