From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Mon, 14 Jul 2025 20:49:18 +0000
Message-ID: <424368.r3017723001@nixpkgs.nixlore.dev>
In-Reply-To: <424368@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#pullrequestreview-3017723001
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- We should follow up about the `buildPackages` thing.
- There is probably opportunity to clean up things in `configuration-*.nix` by replacing some `export …` statements with `env` in the future.
