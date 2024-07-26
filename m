From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove test-pkgs, buildPackages, and buildFreebsd from excluded-attrnames-at-any-depth
Date: Fri, 26 Jul 2024 00:06:18 +0000
Message-ID: <324696.r2200636307@nixpkgs.nixlore.dev>
In-Reply-To: <324696@nixpkgs.nixlore.dev>
References: <324696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324696#pullrequestreview-2200636307
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Needs a rebase, but I tested `nix-build pkgs/test/release` when merging this into current master, still works, so this LGTM!

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
