From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] lib.licenses.purdueBsd: fix typo in fullName and comment
Date: Wed, 26 Jun 2024 00:28:12 +0000
Message-ID: <322521.patch.9cc4b11af89d@nixpkgs.nixlore.dev>
In-Reply-To: <322521@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521/commits/9cc4b11af89d6cf098f2c7f21afb651046f65e38
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 73d51f57534d..61d4ca9d9ee8 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1049,7 +1049,7 @@ in mkLicense lset) ({
   };
 
   purdueBsd = {
-    fullName = " Purdue BSD-Style License"; # also know as lsof license
+    fullName = "Purdue BSD-Style License"; # also known as lsof license
     url = "https://enterprise.dejacode.com/licenses/public/purdue-bsd";
   };
 
