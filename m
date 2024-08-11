From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib/licenses: busl add spdxid
Date: Sun, 11 Aug 2024 14:07:22 +0000
Message-ID: <333915.patch.c178b444fa70@nixpkgs.nixlore.dev>
In-Reply-To: <333915@nixpkgs.nixlore.dev>
References: <333915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333915/commits/c178b444fa707858f14c2eb48a9157e8b515b2d4
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 67744b499d8a..dcadaa7216dc 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -229,6 +229,7 @@ lib.mapAttrs mkLicense ({
   };
 
   bsl11 = {
+    spdxId = "BUSL-1.1";
     fullName = "Business Source License 1.1";
     url = "https://mariadb.com/bsl11";
     free = false;
