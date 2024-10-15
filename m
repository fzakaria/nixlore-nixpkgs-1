From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyqt6: 6.7.0.dev2404081550 -> 6.8.0.dev2410061818
Date: Tue, 15 Oct 2024 13:29:44 +0000
Message-ID: <348697.c2413923350@nixpkgs.nixlore.dev>
In-Reply-To: <348697@nixpkgs.nixlore.dev>
References: <348697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348697#issuecomment-2413923350
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Arch just updated to another developement version](https://gitlab.archlinux.org/archlinux/packaging/packages/pyqt6/-/commit/c20cb1b3a853ea108dcb0c57a4928f51446d713f), stating compatibility with qt 6.8 as reason. Maybe we can do that too.

They have already released a new version and the one in Arch is removed, I found the new version but this seems very dangerous to rely on. Can we get web archive to archive the url for us?

edit: The internet archive has issues currently so we can't create a snapshot, see https://x.com/brewster_kahle/status/1845688309085065571. This is probably too dangerous to merge as is since they seem to remove old dev packages.
