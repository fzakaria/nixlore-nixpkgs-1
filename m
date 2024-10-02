From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.licenses.purdueBsd: fix typo in fullName and comment
Date: Wed, 02 Oct 2024 00:46:57 +0000
Message-ID: <345813.patch.0d64d6c0d8df@nixpkgs.nixlore.dev>
In-Reply-To: <345813@nixpkgs.nixlore.dev>
References: <345813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345813/commits/0d64d6c0d8df272505a0a620c2363d29abbb4b8d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 92b1b2966ecc..fb7b6c2e837f 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1097,7 +1097,7 @@ lib.mapAttrs mkLicense ({
   };
 
   purdueBsd = {
-    fullName = " Purdue BSD-Style License"; # also know as lsof license
+    fullName = "Purdue BSD-Style License"; # also known as lsof license
     url = "https://enterprise.dejacode.com/licenses/public/purdue-bsd";
   };
 
