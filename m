From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerjython: init at 2.39
Date: Sun, 23 Jun 2024 04:27:48 +0000
Message-ID: <316431.c2184504089@nixpkgs.nixlore.dev>
In-Reply-To: <316431@nixpkgs.nixlore.dev>
References: <316431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431#issuecomment-2184504089
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

web.archive.org is used extensively throughout the tree (112 files in `pkgs/` matching it), and doesn’t carry as many of the supply chain security risks as using a binary from an unreviewed maintainer‐controlled source. The Internet Archive regularly serves files of far greater size than that through their collections, and you can mark this package as `unfreeRedistributable` ([“Any such service or product may be shared and distributed freely, provided the TJ Group is identified as the original copyright holder.”](https://tigerjython.ch/en/legal/terms)) to get nixos.org to cache it, so I think that’s a far preferable solution.
