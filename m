From: "ProvoK" <ProvoK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroic: seems to try and launch /usr/bin/umu-run
Date: Mon, 28 Jul 2025 05:46:16 +0000
Message-ID: <424418.c3125614611@nixpkgs.nixlore.dev>
In-Reply-To: <424418@nixpkgs.nixlore.dev>
References: <424418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424418#issuecomment-3125614611
X-GitHub-Login: ProvoK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same issue here, it started happening once I moved from 24.11 to 25.05 of nixpkgs.

For some reason getting back to 24.11 for heroic warns me about electron version being EOL, so I've tried "rolling" (github:NixOS/nixpkgs?ref=nixos-unstable) and seems working

TLDR; try `github:NixOS/nixpkgs?ref=nixos-unstable`  (just for `heroic` ofc)
