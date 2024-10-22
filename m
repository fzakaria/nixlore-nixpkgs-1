From: "caryoscelus" <caryoscelus@gmx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] cataclysm-bn-git: fixes
Date: Tue, 22 Oct 2024 11:14:28 +0000
Message-ID: <350460.patch.0ca204e91579@nixpkgs.nixlore.dev>
In-Reply-To: <350460@nixpkgs.nixlore.dev>
References: <350460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350460/commits/0ca204e91579e4d6c2b9226158664eb76d5f2eba
X-GitHub-Login: caryoscelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add @caryoscelus to maintainer list
- fix version schema
- bump to latest git
---
 maintainers/maintainer-list.nix     | 6 ++++++
 pkgs/games/cataclysm-dda/bn-git.nix | 6 +++---
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 25e657c37d32..1533a250b7b7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4114,6 +4114,12 @@
     githubId = 5241813;
     name = "Carter Sande";
   };
+  caryoscelus = {
+    email = "caryoscelus@gmx.com";
+    matrix = "@caryoscelus:matrix.org";
+    github = "caryoscelus";
+    githubId = 1758893;
+  };
   casaca = {
     name = "J McNutt";
     email = "jmacasac@hotmail.com";
diff --git a/pkgs/games/cataclysm-dda/bn-git.nix b/pkgs/games/cataclysm-dda/bn-git.nix
index b86c9ba773c2..aff317758871 100644
--- a/pkgs/games/cataclysm-dda/bn-git.nix
+++ b/pkgs/games/cataclysm-dda/bn-git.nix
@@ -2,9 +2,9 @@
 , tiles ? true
 , debug ? false
 , useXdgDir ? false
-, version ? "2025-05-14"
-, rev ? "5fe71bf02f544436e0f218ed53f4a4f0f560be6b"
-, sha256 ? "sha256-hfeHrvZjo7ttLG4SQmlJ//xUt8wUU9DY1K9FrVpZKGA="
+, version ? "v0.8.0-unstable-2025-05-17"
+, rev ? "4192d73997fa78a05e06b99fae8e34dd021226c5"
+, sha256 ? "sha256-jeyyJw5tkgvVgvpnDj5XkobzP8NBMd0YFk2ShTRcd9U="
 }:
 
 let
