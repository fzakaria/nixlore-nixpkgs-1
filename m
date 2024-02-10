From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libretro: improve update_cores.py script
Date: Sat, 10 Feb 2024 16:58:29 +0000
Message-ID: <287812.c1937062667@nixpkgs.nixlore.dev>
In-Reply-To: <287812@nixpkgs.nixlore.dev>
References: <287812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287812#issuecomment-1937062667
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada Sounds great. I think that you could pin current [`master`](https://github.com/seppeljordan/nix-prefetch-github/commit/1609f8195102f8aa66f600df4fefd8f2709cfe0c) in this PR. It should be backwards compatible with the latest release of `nix-prefetch-github` (and hopefully not break anything for the sake of this PR).
