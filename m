From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] lib/licenses: add amulet
Date: Thu, 14 Nov 2024 23:58:00 +0000
Message-ID: <356035.patch.055947c5798f@nixpkgs.nixlore.dev>
In-Reply-To: <356035@nixpkgs.nixlore.dev>
References: <356035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356035/commits/055947c5798f011d00f4efcd8cf1abb7dc00b531
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 11b0314e9d70..2c10f931db3f 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -97,6 +97,14 @@ lib.mapAttrs mkLicense ({
     fullName = "Academy of Motion Picture Arts and Sciences BSD";
   };
 
+  amulet = {
+    fullName = "Amulet Team License 1.0.0";
+    url = "https://github.com/Amulet-Team/Amulet-NBT/blob/4.0/LICENSE";
+    free = false;
+    # Amulet Team License is based on Polyform Shield which allows non-competitive distribution
+    redistributable = true;
+  };
+
   aom = {
     fullName = "Alliance for Open Media Patent License 1.0";
     url = "https://aomedia.org/license/patent-license/";
