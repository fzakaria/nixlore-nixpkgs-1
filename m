From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: fix for binutils 2.44
Date: Wed, 23 Apr 2025 10:02:08 +0000
Message-ID: <401082.c2823765670@nixpkgs.nixlore.dev>
In-Reply-To: <401082@nixpkgs.nixlore.dev>
References: <401082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401082#issuecomment-2823765670
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SFrijters Ah I see, I missed that unstable wine inherits patches from the stable version. `nixosTests.wine.wineWowPackages-staging` indeed fails at the patching phase. Please feel free to fix this PR as you see fit (or redo it if you'd like). I can test unstable versions if needed, but as I see the issue currently, since unstable is 10.5, it doesn't need patches.

EDIT: `nixosTests.wine.wineWowPackages-staging`, `nixosTests.wine.wineWowPackages-unstable` build successfully for me on current master (without this PR), so this should only be about stable.
