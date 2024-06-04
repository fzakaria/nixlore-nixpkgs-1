From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/make-tarball.nix: avoid hardlinks
Date: Tue, 04 Jun 2024 08:20:16 +0000
Message-ID: <317122.c2146903938@nixpkgs.nixlore.dev>
In-Reply-To: <317122@nixpkgs.nixlore.dev>
References: <317122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317122#issuecomment-2146903938
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note we already encountered same kind of issues when building a Docker layer: https://github.com/nixos/nixpkgs/blob/ae983e03fa6dc7f15a3b35fbf3ac606149a16b88/pkgs/build-support/docker/default.nix#L413
