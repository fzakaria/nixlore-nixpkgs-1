From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.licenses.iasl: correct fullName
Date: Wed, 02 Oct 2024 00:46:55 +0000
Message-ID: <345813.patch.61d3c038d65e@nixpkgs.nixlore.dev>
In-Reply-To: <345813@nixpkgs.nixlore.dev>
References: <345813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345813/commits/61d3c038d65e80b14d9d8e0f2202203eb8d3d193
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index b1da1541c21d..ae8c924ca2dd 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -670,7 +670,7 @@ lib.mapAttrs mkLicense ({
   # Intel's license, seems free
   iasl = {
     spdxId = "Intel-ACPI";
-    fullName = "iASL";
+    fullName = "Intel ACPI Software License Agreement";
     url = "https://old.calculate-linux.org/packages/licenses/iASL";
   };
 
