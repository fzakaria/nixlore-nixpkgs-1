From: "stalkerhumanoid" <stalkerhumanoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mediafile: 0.10.1 -> 0.12.0
Date: Thu, 14 Mar 2024 11:25:16 +0000
Message-ID: <291184.c1997228370@nixpkgs.nixlore.dev>
In-Reply-To: <291184@nixpkgs.nixlore.dev>
References: <291184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291184#issuecomment-1997228370
X-GitHub-Login: stalkerhumanoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the issue, was getting beets and beets-unstable mixed up, realized it was just that the stable beets version (which is very old at this point) was incompatible with the mediafile update. I pinned the stable to 0.10.1.

Result of `nixpkgs-review pr 291184` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  27 packages built:

- beets (beetsPackages.beets ,beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist ,beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc ,beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man ,beetsPackages.beets.man)
- beetsPackages.alternatives
- beetsPackages.alternatives.dist
- beetsPackages.beets-minimal
- beetsPackages.beets-minimal.dist
- beetsPackages.beets-minimal.doc
- beetsPackages.beets-minimal.man
- beetsPackages.copyartifacts
- beetsPackages.copyartifacts.dist
- beetsPackages.extrafiles
- beetsPackages.extrafiles.dist
- home-assistant-component-tests.apple_tv
- python311Packages.mediafile
- python311Packages.mediafile.dist
- python311Packages.pyatv
- python311Packages.pyatv.dist
- python312Packages.mediafile
- python312Packages.mediafile.dist
- python312Packages.pyatv
- python312Packages.pyatv.dist
