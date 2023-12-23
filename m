From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] lib/license: add dtoa
Date: Sat, 23 Dec 2023 13:16:08 +0000
Message-ID: <276302.patch.95f9761fd96a@nixpkgs.nixlore.dev>
In-Reply-To: <276302@nixpkgs.nixlore.dev>
References: <276302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276302/commits/95f9761fd96a64fd82ea6feb57b9cf190a636a50
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 85eb7292bccf..0dfd8ef5e69c 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -405,6 +405,11 @@ in mkLicense lset) ({
     fullName = "Detection Rule License 1.0";
   };
 
+  dtoa = {
+    spdxId = "dtoa";
+    fullName = "dtoa License";
+  };
+
   eapl = {
     fullName = "EPSON AVASYS PUBLIC LICENSE";
     url = "https://avasys.jp/hp/menu000000700/hpg000000603.htm";
