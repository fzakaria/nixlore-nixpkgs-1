From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmirage: 3.2.9 -> 3.2.10
Date: Sun, 30 Mar 2025 12:44:29 +0000
Message-ID: <394595.patch.0fa45f1fd01f@nixpkgs.nixlore.dev>
In-Reply-To: <394595@nixpkgs.nixlore.dev>
References: <394595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394595/commits/0fa45f1fd01f70d8804ece1d9455d58a4b2274ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/cdemu/libmirage.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/emulators/cdemu/libmirage.nix b/pkgs/applications/emulators/cdemu/libmirage.nix
index 8015093207c1..811dc33858cc 100644
--- a/pkgs/applications/emulators/cdemu/libmirage.nix
+++ b/pkgs/applications/emulators/cdemu/libmirage.nix
@@ -20,9 +20,9 @@
 let
   inherit
     (callPackage ./common-drv-attrs.nix {
-      version = "3.2.9";
+      version = "3.2.10";
       pname = "libmirage";
-      hash = "sha256-JBd+wHSZRyRW1SZsaAaRO2dNUFkpwRCr3s1f39KyWIs=";
+      hash = "sha256-+T5Gu3VcprCkSJcq/kTySRnNI7nc+GbRtctLkzPhgK4=";
     })
     pname
     version
