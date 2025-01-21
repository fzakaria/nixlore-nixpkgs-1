From: "loewenheim" <loewenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pay-respects: Fails to build on macOS
Date: Tue, 21 Jan 2025 17:54:35 +0000
Message-ID: <375485.c2605393210@nixpkgs.nixlore.dev>
In-Reply-To: <375485@nixpkgs.nixlore.dev>
References: <375485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375485#issuecomment-2605393210
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SigmaSquadron Since the project contains its own `flake.nix`, I tried building that and it works on `master`, but not at the commit that `nixpkgs` uses. A few minutes of `git bisect` later and the first working commit is https://codeberg.org/iff/pay-respects/commit/afa6ef302d453084e657b836fdd58d622df656a3. Unfortunately there is no release including this commit yet. We could bump the version to 0.6.11 and point to this revision, though.

If you like I can open a PR.
