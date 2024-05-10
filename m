From: "Jacek Generowicz" <jacg@my-post-office.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Elide mention of dub lockfiles
Date: Fri, 10 May 2024 08:59:26 +0000
Message-ID: <310538.patch.a38e466049a1@nixpkgs.nixlore.dev>
In-Reply-To: <310538@nixpkgs.nixlore.dev>
References: <310538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310538/commits/a38e466049a141b3d8f2ba1f57411dda454250be
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 nixos/doc/manual/release-notes/rl-2405.section.md | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 88c2888bb9ce..3e77e46f3925 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -568,8 +568,7 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
   The `nimPackages` and `nim2Packages` sets have been removed.
   See https://nixos.org/manual/nixpkgs/unstable#nim for more information.
 
-- `buildDubPackage` can now be used to build Programs written in [D](https://dlang.org/) using the `dub` build
-  system and package manager and utilizing lockfiles provided by the new `dub-to-nix` helper program.
+- `buildDubPackage` can now be used to build Programs written in [D](https://dlang.org/) using the `dub` build system and package manager.
   See the [D section](https://nixos.org/manual/nixpkgs/unstable#dlang) in the manual for more information.
 
 - [`portunus`](https://github.com/majewsky/portunus) has been updated to major version 2.
