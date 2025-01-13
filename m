From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruffle: nightly-2024-11-07 -> nightly-2025-01-04
Date: Mon, 13 Jan 2025 16:41:21 +0000
Message-ID: <371012.c2587628049@nixpkgs.nixlore.dev>
In-Reply-To: <371012@nixpkgs.nixlore.dev>
References: <371012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371012#issuecomment-2587628049
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I force pushed the PR to fix the issue with the desktop file on Linux which had `Exec=ruffle %u` instead of `Exec=ruffle_desktop %u` and tested its integration with the desktop using `nix profile install .#ruffle`
