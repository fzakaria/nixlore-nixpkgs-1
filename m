From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: add new hooks
Date: Sun, 16 Feb 2025 18:51:00 +0000
Message-ID: <370869.c2661567863@nixpkgs.nixlore.dev>
In-Reply-To: <370869@nixpkgs.nixlore.dev>
References: <370869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370869#issuecomment-2661567863
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Please use something other than `$NIX_BUILD_TOP`, because it breaks under nix-shell and with the `keepBuildTree` setup hook. See #189691.

That really wasn't the relevant part of my question. You've already made your point in https://github.com/NixOS/nixpkgs/pull/370869#discussion_r1947939618, maybe we should consider opening another PR where we can discuss moving away from `NIX_BUILD_TOP`?

My question was whether we could extend the `writableTmpDirAsHome` hook such that it only affects specific phases. My `preCheck` and `postCheck` were purely demonstrative examples of one way it could be done _without_ this hook.
