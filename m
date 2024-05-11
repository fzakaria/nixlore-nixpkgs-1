From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] update lua package set + several small fixes
Date: Sat, 11 May 2024 04:31:55 +0000
Message-ID: <305799.c2105539933@nixpkgs.nixlore.dev>
In-Reply-To: <305799@nixpkgs.nixlore.dev>
References: <305799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305799#issuecomment-2105539933
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's probably worse that merging `master` into `staging-next` now gives a conflict in `pkgs/development/lua-modules/generated-packages.nix`, and I couldn't immediately see how to resolve it.
