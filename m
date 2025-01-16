From: "Matthew T. Pham (NixOS)" <mtpham.nixos@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add mtpham99
Date: Thu, 16 Jan 2025 10:02:56 +0000
Message-ID: <374269.patch.d0db877f36a7@nixpkgs.nixlore.dev>
In-Reply-To: <374269@nixpkgs.nixlore.dev>
References: <374269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374269/commits/d0db877f36a70b356e415763de3c22ba7ee8c9ee
X-GitHub-Login: mtpham99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 98a9caf1e9f1..0a97136143c8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15640,6 +15640,13 @@
     githubId = 2176611;
     name = "Marko Poikonen";
   };
+  mtpham99 = {
+    name = "Matthew Pham";
+    email = "mtpham.nixos@protonmail.com";
+    github = "mtpham99";
+    githubId = 72663763;
+    keys = [ { fingerprint = "DB3E A12D B291 594A 79C5 F6B3 10AB 6868 37F6 FA3F"; } ];
+  };
   mtreca = {
     email = "maxime.treca@gmail.com";
     github = "mtreca";
