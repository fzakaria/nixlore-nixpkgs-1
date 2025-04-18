From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: Remove use of apple_sdk framework stub paths
Date: Fri, 18 Apr 2025 01:53:14 +0000
Message-ID: <399040.c2814334550@nixpkgs.nixlore.dev>
In-Reply-To: <399040@nixpkgs.nixlore.dev>
References: <399040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399040#issuecomment-2814334550
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I separated each package into a separate commit. I also split out more elaborate pieces out into individual PRs:

- https://github.com/NixOS/nixpkgs/pull/399630
- https://github.com/NixOS/nixpkgs/pull/399609
- https://github.com/NixOS/nixpkgs/pull/399602
- https://github.com/NixOS/nixpkgs/pull/399600 (to fix build of a dependency for `xorg.xorgserver`)

With these merged, we should have no packages using old apple_sdk stub paths in-tree.
