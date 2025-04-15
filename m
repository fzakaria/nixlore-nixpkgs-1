From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvmi: 0.14.0-unstable-2025-02-27 -> 0.14.0-unstable-2025-04-09
Date: Tue, 15 Apr 2025 13:49:42 +0000
Message-ID: <398872.patch.f6121b0b7be4@nixpkgs.nixlore.dev>
In-Reply-To: <398872@nixpkgs.nixlore.dev>
References: <398872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398872/commits/f6121b0b7be41862baf35a4fff7212568000fa4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvmi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libvmi/package.nix b/pkgs/by-name/li/libvmi/package.nix
index 8a0ed3339a74..56f5baf3c663 100644
--- a/pkgs/by-name/li/libvmi/package.nix
+++ b/pkgs/by-name/li/libvmi/package.nix
@@ -24,14 +24,14 @@
 
 let
   pname = "libvmi";
-  version = "0.14.0-unstable-2025-02-27";
+  version = "0.14.0-unstable-2025-04-09";
   libVersion = "0.0.15";
 
   src = fetchFromGitHub {
     owner = "libvmi";
     repo = "libvmi";
-    rev = "f02aeb751fd27bd4ae753dcd5904a4ef3232821e";
-    hash = "sha256-h5kevP8B1iKJBZMaEaxkrAIgnUy7yOCnN3G3oYf/eNo=";
+    rev = "872ccc6efac607b83b603fef691c3641656fed34";
+    hash = "sha256-8rqcDU4y86Uq6I7LOOMhMYWLEt7TxvzHilddUoutMOw=";
   };
 in
 
