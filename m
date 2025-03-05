From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yek: 0.16.0 -> 0.21.0
Date: Wed, 05 Mar 2025 10:22:54 +0000
Message-ID: <380294.c2700488980@nixpkgs.nixlore.dev>
In-Reply-To: <380294@nixpkgs.nixlore.dev>
References: <380294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380294#issuecomment-2700488980
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @yek for educational purposes, what did you run to `Even that builds without error for me somehow.`

i followed your steps and it's not actually building for aarch64 for me, I'm able to run the binary
- Added `boot.binfmt.emulatedSystems = ["aarch64-linux"]` to my nixos config & rebuilt
- Ran `nix-build --argstr system aarch64-linux --expr with import <nixpkgs> {}; callPackage ./package.nix {}`
