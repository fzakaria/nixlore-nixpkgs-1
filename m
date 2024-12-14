From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add capacities.io
Date: Sat, 14 Dec 2024 19:09:02 +0000
Message-ID: <365228.r2504241253@nixpkgs.nixlore.dev>
In-Reply-To: <365228@nixpkgs.nixlore.dev>
References: <365228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365228#pullrequestreview-2504241253
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also need a `meta` attribute, which includes your maintainer entry and the package's metadata information. Please see the [relevant section of the Nixpkgs Manual](https://nixos.org/manual/nixpkgs/unstable/#chap-meta) and the [Maintainers' README](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md).

The commits should also be renamed to:
`maintainers: add innocent-rs` - for your maintainers addition to `maintainer-list.nix`
`capacities-io: init at 1.43.47` - for the package addition.
