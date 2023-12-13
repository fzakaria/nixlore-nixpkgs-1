From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Adds support for `aarch64-linux`
Date: Wed, 13 Dec 2023 23:01:03 +0000
Message-ID: <272432.c1854828296@nixpkgs.nixlore.dev>
In-Reply-To: <272432@nixpkgs.nixlore.dev>
References: <272432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272432#issuecomment-1854828296
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prior to this work (thank you!) i was building signal-desktop from-source in order to support aarch64. if there's interest more broadly in that, feel free to crib from this package: <https://github.com/nix-community/nur-combined/blob/83da3cf27ec66451b5edbb41ee11d164c2be5e86/repos/colinsane/pkgs/additional/signal-desktop-from-src/default.nix>

i never proposed a from-source PR here because i don't have the capacity to be a maintainer for this, and i haven't tested call functionality (yet). but i have used it for messaging daily over the last month and it's been stable. and i've updated Signal versions twice now, each time was painless. so if any maintainer is serious about a from-source build... message me or tag me on the PR for testing/debugging.
