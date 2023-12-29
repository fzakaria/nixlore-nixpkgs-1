From: "Dustin Blackman" <dev@dustinblackman.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add dustinblackman
Date: Fri, 29 Dec 2023 22:06:53 +0000
Message-ID: <277622.patch.ed41690b2fdb@nixpkgs.nixlore.dev>
In-Reply-To: <277622@nixpkgs.nixlore.dev>
References: <277622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277622/commits/ed41690b2fdb9d5a1c249b0a1f7d6996479c29b8
X-GitHub-Login: dustinblackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d274e79238f1..49e5b888060a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5006,6 +5006,15 @@
       fingerprint = "9484 44FC E03B 05BA 5AB0  591E C37B 1C1D 44C7 86EE";
     }];
   };
+  dustinblackman = {
+    email = "nix@dustinblackman.com";
+    github = "dustinblackman";
+    githubId = 5246169;
+    name = "Dustin Blackman";
+    keys = [{
+      fingerprint = "6A34 CFEE 77FE 8257 C3BB  92FE 24C3 FC5D 6987 904B";
+    }];
+  };
   dwarfmaster = {
     email = "nixpkgs@dwarfmaster.net";
     github = "dwarfmaster";
