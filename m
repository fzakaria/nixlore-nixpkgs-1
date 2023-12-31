From: "hitsmaxft" <mfthits@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] add file
Date: Sun, 31 Dec 2023 12:30:26 +0000
Message-ID: <277907.patch.26baaf3cd83d@nixpkgs.nixlore.dev>
In-Reply-To: <277907@nixpkgs.nixlore.dev>
References: <277907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277907/commits/26baaf3cd83d4a2a0fb40fbd69159ccdd2f86865
X-GitHub-Login: hitsmaxft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1dae256051e9..f89c9dea96a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -42100,4 +42100,7 @@ with pkgs;
   insulator2 = callPackage ../applications/misc/insulator2 {};
 
   animdl = python3Packages.callPackage ../applications/video/animdl { };
+
+  arthas = callPackage  ../development/tools/java/arthas {};
+
 }
