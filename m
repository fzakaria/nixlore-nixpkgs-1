From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: remove __attrsFailEvaluation, buildHaskellPackages, and generateOptparseApplicativeCompletions special cases
Date: Fri, 26 Jul 2024 00:01:08 +0000
Message-ID: <324691.r2200632746@nixpkgs.nixlore.dev>
In-Reply-To: <324691@nixpkgs.nixlore.dev>
References: <324691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324691#pullrequestreview-2200632746
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested `nix-build pkgs/test/release` when merging this into current master, still works, so this LGTM!

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
