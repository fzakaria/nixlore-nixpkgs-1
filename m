From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages: remove __attrsFailEvaluation since the attrset evaluates
Date: Fri, 26 Jul 2024 00:00:53 +0000
Message-ID: <324688.r2200632582@nixpkgs.nixlore.dev>
In-Reply-To: <324688@nixpkgs.nixlore.dev>
References: <324688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324688#pullrequestreview-2200632582
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Needs a rebase, but I tested `nix-build pkgs/test/release` when merging this into current master, still works, so this LGTM!

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
