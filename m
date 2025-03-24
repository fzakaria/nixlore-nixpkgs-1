From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box86: Migrate to by-name
Date: Mon, 24 Mar 2025 15:53:09 +0000
Message-ID: <392595.c2748611337@nixpkgs.nixlore.dev>
In-Reply-To: <392595@nixpkgs.nixlore.dev>
References: <392595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392595#issuecomment-2748611337
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

./maintainers/scripts/nixpkgs-lint.pl -p 86Box output:

=== Package meta information ===

_86Box: Lacks a maintainer
_86Box-with-roms: Lacks a maintainer

=== Package name collisions ===

The following attributes evaluate to a package named ‘86Box-4.2.1’:
  _86Box, _86Box-with-roms

=== Bottom line ===
Number of packages: 2
Number of bad names: 0
Number of missing maintainers: 2
Number of missing platforms: 0
Number of missing licenses: 0
Number of missing descriptions: 0
Number of bad descriptions: 0
Number of name collisions: 1
