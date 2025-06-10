From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: accept `nix` directly
Date: Tue, 10 Jun 2025 23:04:04 +0000
Message-ID: <415662.r2915228838@nixpkgs.nixlore.dev>
In-Reply-To: <415662@nixpkgs.nixlore.dev>
References: <415662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415662#pullrequestreview-2915228838
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Requesting changes for restoring `nixVersions.latest` per @wolfgangwalther; rest LGTM.

The Nix version comes from [`cachix/install-nix-action` (currently version 31.4.0)](https://github.com/cachix/install-nix-action/releases/tag/v31.4.0) which installs Nix 2.29.0.
