From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: remove `tree-root-file` default
Date: Wed, 21 May 2025 16:53:30 +0000
Message-ID: <407681.c2898623069@nixpkgs.nixlore.dev>
In-Reply-To: <407681@nixpkgs.nixlore.dev>
References: <407681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407681#issuecomment-2898623069
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should wait for `2.3.1` to propagate into `nixos-unstable` so we can update the `nixpkgs` input in `treefmt-nix` and have this work out of the box without users needing to override `treefmt-nix`'s `nixpkgs` input.

This PR targets `master`, so we already have `2.3.1`.

I'm not sure I follow why this change to nixfmt-tree has any effect on treefmt-nix though?
