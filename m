From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beets: 2.3.0 -> 2.3.1
Date: Wed, 14 May 2025 14:16:51 +0000
Message-ID: <407003.c2880424423@nixpkgs.nixlore.dev>
In-Reply-To: <407003@nixpkgs.nixlore.dev>
References: <407003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407003#issuecomment-2880424423
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog for reference: https://github.com/beetbox/beets/releases/tag/v2.3.1
Everything compiles. I am wondering why the poetry version pin doesn't need to be relaxed, as beets 2.3.1 pins it to <2, yet we have >=2 in nixpkgs.
Also, is there a reason to keep around the optional lists in dependencies and nativeCheckInputs, since now both unstable and stable beets are above the version that is checked for? Sorry if that was discussed elsewhere.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 407003`

---
### `x86_64-linux`

  :white_check_mark: 21 packages built:

- beets (beetsPackages.beets, beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man)
- beetsPackages.alternatives
- beetsPackages.alternatives.dist
- beetsPackages.audible
- beetsPackages.audible.dist
- beetsPackages.beets-minimal
- beetsPackages.beets-minimal.dist
- beetsPackages.beets-minimal.doc
- beetsPackages.beets-minimal.man
- beetsPackages.copyartifacts
- beetsPackages.copyartifacts.dist
- beetsPackages.filetote
- beetsPackages.filetote.dist
- supergee
