From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_vector:_0.34.2_=E2=86=92_0.35.0?=
Date: Thu, 11 Jan 2024 16:20:22 +0000
Message-ID: <280027.c1887512685@nixpkgs.nixlore.dev>
In-Reply-To: <280027@nixpkgs.nixlore.dev>
References: <280027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280027#issuecomment-1887512685
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what's happening there - I did another build on a separate box with:
```
$ nix build -I nixpkgs=channel:nixos-unstable --impure --expr "with import <nixpkgs> {}; callPackage ./nixpkgs/pkgs/tools/misc/vector/default.nix { CoreServices = null; Security = null; rust-jemalloc-sys = null; SystemConfiguration = null; }"
```
...and that succeeded. Just rebase'd `master` on top in case it was a transitory blip.
