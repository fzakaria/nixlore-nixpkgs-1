From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Wed, 07 May 2025 23:59:33 +0000
Message-ID: <404973.c2860857814@nixpkgs.nixlore.dev>
In-Reply-To: <404973@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#issuecomment-2860857814
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, force-pushed to change `overrides` back to `fixups` (and making a note about how there's no "fixup" for versioned packages since they only apply to the base package, by pname) and floated the imports in `pkgs/top-level/cuda-packages.nix` back down and inline.
