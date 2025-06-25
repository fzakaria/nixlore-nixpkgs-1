From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-25.05] home-assistant: 2025.5.2 -> 2025.5.3
Date: Wed, 25 Jun 2025 21:22:18 +0000
Message-ID: <420026.c3006186459@nixpkgs.nixlore.dev>
In-Reply-To: <420026@nixpkgs.nixlore.dev>
References: <420026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420026#issuecomment-3006186459
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A home-assistant` and `nix-build -A home-assistant.passthru.tests` both succeed on `x86_64-linux` when this changeset is based on `nixos-25.05` (which I chose instead of `release-25.05` to avoid some rebuilds). They fail when it is based on staging due to `python313Packages.networkx` failing to build.
