From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javaPackages.compiler.adoptopenjdk: all attrsets evaluate, so remove __attrsFailEvaluation
Date: Thu, 25 Jul 2024 23:59:57 +0000
Message-ID: <324680.r2200631944@nixpkgs.nixlore.dev>
In-Reply-To: <324680@nixpkgs.nixlore.dev>
References: <324680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324680#pullrequestreview-2200631944
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested `nix-build pkgs/test/release` when merging this into current master, still works, so this LGTM!

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
