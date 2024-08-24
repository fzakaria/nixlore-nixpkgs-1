From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xtf: init at 0-unstable-2024-07-25
Date: Sat, 24 Aug 2024 14:15:59 +0000
Message-ID: <335855.c2308410176@nixpkgs.nixlore.dev>
In-Reply-To: <335855@nixpkgs.nixlore.dev>
References: <335855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335855#issuecomment-2308410176
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Removed `DESTDIR` override; we need `xtfdir` to include the `$out` path anyway.
- Added `graphviz` so we can generate dot graphs for the documentation.
- Added `xtf` entry to the list of important Xen-related packages.
- Added a trivial update script.
