From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: allow one level of introspection before applying __attrsFailEvaluation
Date: Thu, 25 Jul 2024 23:59:44 +0000
Message-ID: <324675.r2200631810@nixpkgs.nixlore.dev>
In-Reply-To: <324675@nixpkgs.nixlore.dev>
References: <324675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324675#pullrequestreview-2200631810
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested `nix-build pkgs/test/release` when merging this into current master, still works, so this LGTM!

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
