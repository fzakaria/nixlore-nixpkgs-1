From: "Manuel Bergler" <berglerma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aqbanking: 6.5.12beta -> 6.6.0
Date: Sun, 12 Jan 2025 11:36:31 +0000
Message-ID: <373153.patch.1c38971f5e49@nixpkgs.nixlore.dev>
In-Reply-To: <373153@nixpkgs.nixlore.dev>
References: <373153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373153/commits/1c38971f5e49648ad216df678ece0e2c64ecf2e6
X-GitHub-Login: Corristo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aqbanking/sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/aqbanking/sources.nix b/pkgs/development/libraries/aqbanking/sources.nix
index aff1447c9fdd..0381db1f9b68 100644
--- a/pkgs/development/libraries/aqbanking/sources.nix
+++ b/pkgs/development/libraries/aqbanking/sources.nix
@@ -15,8 +15,8 @@
 
   # https://www.aquamaniac.de/rdm/projects/aqbanking/files
   aqbanking = {
-    version = "6.5.12beta";
-    hash = "sha256-TH6+eEiULmOciB1Mqo4vjgF9JbF4BW+llrTjS6BtctY=";
-    releaseId = "526";
+    version = "6.6.0";
+    hash = "sha256-N2NEh7lbrXKxshOXvOCMtLFeE8slOIZ2fJjzFxLkC/s=";
+    releaseId = "531";
   };
 }
