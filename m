From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_freecad:_0.21.2_=E2=86=92_1.0rc2?=
Date: Sat, 21 Sep 2024 23:47:40 +0000
Message-ID: <343592.c2365362962@nixpkgs.nixlore.dev>
In-Reply-To: <343592@nixpkgs.nixlore.dev>
References: <343592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343592#issuecomment-2365362962
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres @gebner I suspect there is some cruft in the derivation that could be removed, as there are many more dependencies than in [my freecad.nix flake](https://github.com/srounce/freecad.nix) which contains only what is needed to build plus some optional ones for the features I use. However as I don't use every single feature I'm unsure as to whether some of these dependencies are required by the features that I don't use.
