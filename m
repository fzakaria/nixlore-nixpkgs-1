From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace darwin.apple_sdk_11_0.stdenv with stdenv on darwin
Date: Fri, 03 Jan 2025 23:02:26 +0000
Message-ID: <370661.c2569915534@nixpkgs.nixlore.dev>
In-Reply-To: <370661@nixpkgs.nixlore.dev>
References: <370661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370661#issuecomment-2569915534
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like there’s a few more of these references remaining in `all-packages.nix` and elsewhere (and not just because of stuff that needs to go to staging)? I ran into one while preparing another clean‐up PR. (Happy to deal with them myself since I have like ~100 commits for this kind of thing queued up anyway.)
