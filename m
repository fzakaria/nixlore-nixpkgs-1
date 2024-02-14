From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.stem: 1.8.3-unstable-2024-02-11 -> 1.8.3-unstable-2024-02-13
Date: Wed, 14 Feb 2024 05:39:48 +0000
Message-ID: <288707.c1943117529@nixpkgs.nixlore.dev>
In-Reply-To: <288707@nixpkgs.nixlore.dev>
References: <288707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288707#issuecomment-1943117529
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 288707` run on `x86_64-linux`

  4 packages failed to build (all already failing before this patch due to python 3.12 problems):

- python312Packages.stem
- python312Packages.stem.dist
- python312Packages.torrequest
- python312Packages.torrequest.dist

  18 packages built:

- electron-cash
- electron-cash.dist
- maigret
- maigret.dist
- nyx
- nyx.dist
- onioncircuits
- onioncircuits.dist
- prometheus-tor-exporter
- python311Packages.stem
- python311Packages.stem.dist
- python311Packages.torrequest
- python311Packages.torrequest.dist
- qutebrowser
- qutebrowser-qt5
- qutebrowser-qt5.dist
- qutebrowser.dist
- sherlock

Result of `nixpkgs-review pr 288707` run on `x86_64-darwin`

  2 packages marked as broken and skipped:

- onioncircuits
- onioncircuits.dist

  4 packages failed to build (all already failing before this patch due to python 3.12 problems):

- python312Packages.stem
- python312Packages.stem.dist
- python312Packages.torrequest
- python312Packages.torrequest.dist

  16 packages built:

- electron-cash
- electron-cash.dist
- maigret
- maigret.dist
- nyx
- nyx.dist
- prometheus-tor-exporter
- python311Packages.stem
- python311Packages.stem.dist
- python311Packages.torrequest
- python311Packages.torrequest.dist
- qutebrowser
- qutebrowser-qt5
- qutebrowser-qt5.dist
- qutebrowser.dist
- sherlock
