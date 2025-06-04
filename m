From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 2.5.0 -> 2.7.0
Date: Wed, 04 Jun 2025 12:26:00 +0000
Message-ID: <412902.c2939844043@nixpkgs.nixlore.dev>
In-Reply-To: <412902@nixpkgs.nixlore.dev>
References: <412902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412902#issuecomment-2939844043
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds Generated files may never be edited. Additional changes are applied via overrides in `pkgs/development/haskell-modules/configuration-*.nix`. For your case (fixing a build issue that is expected to be addressed by upstream at some point), `configuration-common.nix` is appropriate. Regressions that are introduced on other branches are fine to be fixed there as well (though you need to watch out for mass rebuilds, but I don't expect one in this case). We'll deal with the merge conflict if one happens at all.
