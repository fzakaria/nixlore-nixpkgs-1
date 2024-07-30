From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hurl
Date: Tue, 30 Jul 2024 22:39:41 +0000
Message-ID: <331169.c2259322320@nixpkgs.nixlore.dev>
In-Reply-To: <331169@nixpkgs.nixlore.dev>
References: <331169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331169#issuecomment-2259322320
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra build:
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.hurl.x86_64-linux
https://hydra.nixos.org/build/267690402

Upstream issue:
https://github.com/Orange-OpenSource/hurl/issues/3057
It seems like to build it on rust 1.79 it needs a patch from:
https://github.com/Orange-OpenSource/hurl/pull/2923
https://github.com/Orange-OpenSource/hurl/commit/d51c275fc63d1ee5bbdc6fc70279ec8dae86a9c1.patch
(that is not in any release tag yet)
