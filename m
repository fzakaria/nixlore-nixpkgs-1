From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5: remove __attrsFailEvaluation as all attrsets evaluate
Date: Thu, 25 Jul 2024 23:58:46 +0000
Message-ID: <324622.r2200631237@nixpkgs.nixlore.dev>
In-Reply-To: <324622@nixpkgs.nixlore.dev>
References: <324622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324622#pullrequestreview-2200631237
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested `nix-build pkgs/test/release` when merging this into current master, still works, so this LGTM!

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
