From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 2.5.0 -> 2.7.0
Date: Sun, 05 Oct 2025 08:06:02 +0000
Message-ID: <412902.c3368846525@nixpkgs.nixlore.dev>
In-Reply-To: <412902@nixpkgs.nixlore.dev>
References: <412902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412902#issuecomment-3368846525
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libtorch-ffi will be 2.0.1.8 in the next update.
https://raw.githubusercontent.com/NixOS/nixpkgs/refs/heads/haskell-updates/pkgs/development/haskell-modules/hackage-packages.nix

This PR should be able to be merged after haskell-updates is merged.
I think it would be fine to just wait, but what is the best flow to follow if we want to do it quickly?
It would be good to submit a PR to increase the version of a specific package, but I don't want to be locked into that version.
Basically, we can just use the latest version from hackage.
